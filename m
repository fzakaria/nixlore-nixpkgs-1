From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject` using wrong PHP package?
Date: Tue, 17 Oct 2023 08:58:27 +0000
Message-ID: <261500.c1765978299@nixpkgs.nixlore.dev>
In-Reply-To: <261500@nixpkgs.nixlore.dev>
References: <261500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261500#issuecomment-1765978299
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look, and for reminding me about adding extensions in `composer.json`.

> 1. Your `vendorHash` in the original example is wrong,

That's strange, I produced it by setting it to `lib.fakeHash` and substituting as usual. I cannot verify your claim.

> 2. Building my example derivation as it is, just works,

Yes, I can confirm that the derivation you posted builds on my machine.

> 3. If you replace `phpWithExtensions.buildComposerProject` by `php.buildComposerProject`, you can notice that you are not able to build it any more.

Yes, I observe the same.

> This is a proof that the builder is using the proper PHP version when installing the application.

I do not agree. Your derivation does not print/check paths of the `php` executables, and it also does not invoke `php --ri redis`. I expect both paths to be the same, or have an explanation for why they are different, and I expect `php --ri redis` to succeed. Merging the following into your derivation...
```nix
{
  # ...
  nativeBuildInputs = [ which ];
  buildPhase = ''
    echo $(readlink -f $(which php))
    # should be the same as
    echo ${lib.getExe phpWithExtensions}
    # should be different from
    echo ${lib.getExe php}

    # Missing extension is how I discovered this bug.
    php --ri redis
  '';
}
```
... produces ...
```
/nix/store/dql6aw4hg13mwih4f7y882gqf508654m-php-with-extensions-8.2.11/bin/php
/nix/store/jl9lgfclk8x51scz0i529pyyi2qa2ygn-php-with-extensions-8.2.11/bin/php
/nix/store/dql6aw4hg13mwih4f7y882gqf508654m-php-with-extensions-8.2.11/bin/php
Extension 'redis' not present.
```
on my machine. So I unfortunately cannot accept your proof.

Taking your hint about `{ "require": { "ext-redis": "*" } }` I improve my counterexample, which I expect to build but it does not:

<pre>
{ lib, php, runCommand, which }: let
  phpWithExtensions = php.withExtensions ({ enabled, all }: enabled ++ [all.redis]);
in
phpWithExtensions.buildComposerProject (finalAttrs: {
  pname = "test";
  version = "0.0.1";
  src = runCommand "test" {} ''
    mkdir -p $out
    echo """
    {
      \"name\": \"test/test\",
      \"description\": \"test\",
      \"license\": \"GPL-3.0-or-later\",
      \"require\": {
        \"ext-redis\": \"*\"
      }
    }
    """ > $out/composer.json
    echo """
    {
      \"_readme\": [
        \"This file locks the dependencies of your project to a known state\",
        \"Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies\",
        \"This file is @generated automatically\"
      ],
      \"content-hash\": \"269c0e53d75c239a140c4d449e96df93\",
      \"packages\": [],
      \"packages-dev\": [],
      \"aliases\": [],
      \"minimum-stability\": \"stable\",
      \"stability-flags\": [],
      \"prefer-stable\": false,
      \"prefer-lowest\": false,
      \"platform\": {
        \"ext-redis\": \"*\"
      },
      \"platform-dev\": [],
      \"plugin-api-version\": \"2.6.0\"
    }
    """ > $out/composer.lock
  '';
  vendorHash = "sha256-Ib7cuatJ8iBSEGDvs1QgvOzV2XXI9Pxb7elyQgAR+kY=";

  nativeBuildInputs = [ which ];
  buildPhase = ''
    # The following two lines are different?!
    echo $(readlink -f $(which php))
    echo ${lib.getExe phpWithExtensions}
    echo ${lib.getExe php}

    # Missing extension is how I discovered this bug.
    php --ri redis
  '';
})
</pre>

The only explanation I have so far, is that Composer uses a different PHP than what is on the `$PATH` in the build phase...
