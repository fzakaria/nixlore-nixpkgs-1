From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] liblxi: fix darwin build, use finalAttrs
Date: Mon, 17 Jun 2024 03:07:48 +0000
Message-ID: <319868.rc1642095616@nixpkgs.nixlore.dev>
In-Reply-To: <319868.rc1640935126@nixpkgs.nixlore.dev>
References: <319868@nixpkgs.nixlore.dev> <319868.rc1640935126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319868#discussion_r1642095616
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblxi/default.nix b/pkgs/development/libraries/liblxi/default.nix
> @@ -3,17 +3,24 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "liblxi";
>    version = "1.20";
>  
>    src = fetchFromGitHub {
>      owner = "lxi-tools";
>      repo = "liblxi";
> -    rev = "v${version}";

One of the reasons `finalAttrs` appeals to me is that I can do something like this.

```nix
somePackage.overrideAttrs (previousAttrs: {
  version = newVersion;
  src = previousAttrs.src.overrideAttrs {
    outputHash = newHash;
  };
});
```
