From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Fri, 03 Oct 2025 17:07:09 +0000
Message-ID: <410629.rc2402683724@nixpkgs.nixlore.dev>
In-Reply-To: <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev> <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#discussion_r2402683724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
> @@ -2,48 +2,75 @@
> [...]
> +  debian-extras = fetchzip {
> +    url = "${base_url}-${deb_version}.debian.tar.xz";
> +    hash = "sha256-dR7vZtCV5PjUDlNTWxubxH7eucizkPRaMlyNdziud84=";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname;
> +  inherit version;

```suggestion
  inherit pname version;
```
