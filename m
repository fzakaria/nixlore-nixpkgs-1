From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xnconvert: init at v1.105.0
Date: Thu, 12 Jun 2025 23:22:09 +0000
Message-ID: <416273.rc2143810339@nixpkgs.nixlore.dev>
In-Reply-To: <416273.patch.ecc4bf8acb59@nixpkgs.nixlore.dev>
References: <416273@nixpkgs.nixlore.dev> <416273.patch.ecc4bf8acb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416273#discussion_r2143810339
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xn/xnconvert/package.nix b/pkgs/by-name/xn/xnconvert/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +in
> +appimageTools.wrapType2 rec {
> +  pname = "xnconvert";
> +  version = "1.105.0";
> +
> +  src = fetchurl {
> +    url = "https://download.xnview.com/old_versions/XnConvert/XnConvert-${version}.glibc2.17-x86_64.AppImage";
> +    sha256 = "sha256-eWQSUVxR3G3XbwBCht6LW3t3/N668jH4UqK5OnRY0ko=";

`sha256` is depreciated in favor of SRI hash, thanksfully it is already in the right format, so only the attribute to change:
```suggestion
    hash = "sha256-eWQSUVxR3G3XbwBCht6LW3t3/N668jH4UqK5OnRY0ko=";
```
