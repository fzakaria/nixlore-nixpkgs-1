From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Thu, 27 Feb 2025 20:44:37 +0000
Message-ID: <385409.rc1974313479@nixpkgs.nixlore.dev>
In-Reply-To: <385409.rc1974306704@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev> <385409.rc1974306704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#discussion_r1974313479
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -59,6 +60,7 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    passthru.updateScript.command = [ ./update.sh ];

Aside from the fact that `env.VERGEN_BUILD_DATE` won't be updated if we do that, `nix-update-script` fails, with and without the suggestion above for the src and finalAttrs:
```
--- SHOWING ERROR LOG FOR yazi-25.2.11 ----------------------

Traceback (most recent call last):
  File "/nix/store/zdq6akd9g725irwkgdihsd7pyzi0mdk1-nix-update-1.9.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/zdq6akd9g725irwkgdihsd7pyzi0mdk1-nix-update-1.9.0/lib/python3.12/site-packages/nix_update/__init__.py", line 319, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/nix/store/zdq6akd9g725irwkgdihsd7pyzi0mdk1-nix-update-1.9.0/lib/python3.12/site-packages/nix_update/update.py", line 508, in update
    update_hash = update_version(
                  ^^^^^^^^^^^^^^^
  File "/nix/store/zdq6akd9g725irwkgdihsd7pyzi0mdk1-nix-update-1.9.0/lib/python3.12/site-packages/nix_update/update.py", line 424, in update_version
    raise UpdateError("Could not find a url in the derivations src attribute")
nix_update.errors.UpdateError: Could not find a url in the derivations src attribute
```
Do you know how this can be solved?
