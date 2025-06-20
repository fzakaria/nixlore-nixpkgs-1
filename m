From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicago95-gtk-theme: init at 3.0.1
Date: Fri, 20 Jun 2025 16:00:55 +0000
Message-ID: <418440.rc2159303256@nixpkgs.nixlore.dev>
In-Reply-To: <418440.patch.081780a8ebfb@nixpkgs.nixlore.dev>
References: <418440@nixpkgs.nixlore.dev> <418440.patch.081780a8ebfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418440#discussion_r2159303256
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chicago95-gtk-theme/package.nix b/pkgs/by-name/ch/chicago95-gtk-theme/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
  stdenvNoCC,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation rec {
```

Might be able to get away with `stdenvNoCC` if compilers aren't necessary. Would reduce rebuild frequency :slightly_smiling_face:
