From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyaa: init at 0.9.1
Date: Tue, 25 Mar 2025 17:30:14 +0000
Message-ID: <392566.rc2012596236@nixpkgs.nixlore.dev>
In-Reply-To: <392566.rc2011411535@nixpkgs.nixlore.dev>
References: <392566@nixpkgs.nixlore.dev> <392566.rc2011411535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392566#discussion_r2012596236
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nyaa/package.nix b/pkgs/by-name/ny/nyaa/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  rustPlatform,
> +  versionCheckHook,
> +}:

It's what all of the examples in the nixpkgs manual do as far as I can tell ([1](https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo), [2](https://nixos.org/manual/nixpkgs/stable/#packaging-executables-that-require-wrapping), [3](https://nixos.org/manual/nixpkgs/stable/#python-package-using-setuptools-rust)). It's also very common in nixpkgs to at-least start with lib, rustPlatform and fetchFromGithub:
```
$ rg --multiline "\{\n  lib,\n  rustPlatform,\n  fetchFromGitHub," -l | wc -l
734
```
This is how I would order it:
```
{
  lib,
  rustPlatform,
  fetchFromGithub,
  versionCheckHook,
  nix-update-script,
}:
```
