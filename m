From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Wed, 13 Aug 2025 01:13:34 +0000
Message-ID: <417062.rc2271852169@nixpkgs.nixlore.dev>
In-Reply-To: <417062.patch.a8464be051fe@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.patch.a8464be051fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2271852169
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  buildInputs = [
> +    libepoxy
> +    rutabaga_gfx
> +    (virglrenderer.overrideAttrs {
> +      version = "0.10.4d";
> +      src = fetchurl {
> +        url = "https://gitlab.freedesktop.org/slp/virglrenderer/-/archive/0.10.4d-krunkit/virglrenderer-0.10.4d-krunkit.tar.bz2";

consider structuring the `url` using the `version` attribute.
