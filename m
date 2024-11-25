From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix `hasNoMaintainers` for missing `maintainers` attr
Date: Mon, 25 Nov 2024 21:44:46 +0000
Message-ID: <357674.c2499098616@nixpkgs.nixlore.dev>
In-Reply-To: <357674@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674#issuecomment-2499098616
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is that (at least some) hooks have `meta`:

```
nix-repl> pkgs.updateAutotoolsGnuConfigScriptsHook.meta
{ available = true; broken = false; insecure = false; name = "update-autotools-gnu-config-scripts-hook"; outputsToInstall = [ ... ]; position = "/nix/store/gl89a89vprcbhblycf81r2mx7ypzkiq0-ly4s3hw35dd1c2vsd694y2715pc1d2c1-source/pkgs/build-support/trivial-builders/default.nix:68"; unfree = false; unsupported = false; }

nix-repl> pkgs.autoreconfHook.meta
{ available = true; broken = false; insecure = false; name = "autoreconf-hook"; outputsToInstall = [ ... ]; position = "/nix/store/gl89a89vprcbhblycf81r2mx7ypzkiq0-ly4s3hw35dd1c2vsd694y2715pc1d2c1-source/pkgs/build-support/trivial-builders/default.nix:68"; unfree = false; unsupported = false; }
```

I don't understand why they do though, given how they're defined: [1](
https://github.com/NixOS/nixpkgs/tree/a914d7e87a49f668ad987dcd34740a825f13238a/pkgs/top-level/all-packages.nix#L249) [2](
https://github.com/NixOS/nixpkgs/tree/a914d7e87a49f668ad987dcd34740a825f13238a/pkgs/top-level/all-packages.nix#L186).
