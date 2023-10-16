From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php: `buildComposerProject` using wrong PHP package?
Date: Mon, 16 Oct 2023 21:23:23 +0000
Message-ID: <261500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261500
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I might be misunderstanding, but I believe that there's a bug in `php.buildComposerProject` (or below), since I don't get the `php` I expect in my build script.

### Steps To Reproduce
Try to build the following:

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
      \"license\": \"GPL-3.0-or-later\"
    }
    """ > $out/composer.json
    echo """
    {
      \"_readme\": [
        \"This file locks the dependencies of your project to a known state\",
        \"Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies\",
        \"This file is @generated automatically\"
      ],
      \"content-hash\": \"2f3a1ed4816797820ab9fdbc67c25cc8\",
      \"packages\": [],
      \"packages-dev\": [],
      \"aliases\": [],
      \"minimum-stability\": \"stable\",
      \"stability-flags\": [],
      \"prefer-stable\": false,
      \"prefer-lowest\": false,
      \"platform\": [],
      \"platform-dev\": [],
      \"plugin-api-version\": \"2.3.0\"
    }
    """ > $out/composer.lock
  '';
  vendorHash = "sha256-xuPbVsNwIpVVsXw++0bvevNGwDYZbFvKQNvUauN+Zx8=";

  # Un-commenting this does not help.
  #php = phpWithExtensions;

  nativeBuildInputs = [ which ];
  buildPhase = ''
    # The following two lines are different?!
    echo $(readlink -f $(which php))
    echo ${lib.getExe phpWithExtensions}

    # Missing extension is how I discovered this bug.
    php --ri redis
  '';
})
```

### Expected behavior
`php` inside the derivation should be the same as `phpWithExtensions`, and `php --ri redis` should succeed.

### Notify maintainers

@drupol

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-20.09.2674.a058d005b3c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261500
