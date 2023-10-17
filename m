From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject` using wrong PHP package?
Date: Tue, 17 Oct 2023 07:31:28 +0000
Message-ID: <261500.c1765830432@nixpkgs.nixlore.dev>
In-Reply-To: <261500@nixpkgs.nixlore.dev>
References: <261500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261500#issuecomment-1765830432
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing this quickly before work and I noticed that the builder works as expected.

Here's a new derivation to show you:

```nix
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
})
```

In that derivation, the `composer.json` has been modified, and I just added `"ext-json": "*"` in the `require` section.

What can we notice?

1. Your `vendorHash` in the original example is wrong,
2. Building my example derivation as it is, just works,
3. If you replace `phpWithExtensions.buildComposerProject` by `php.buildComposerProject`, you can notice that you are not able to build it any more.

This is a proof that the builder is using the proper PHP version when installing the application.
