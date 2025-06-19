From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Thu, 19 Jun 2025 10:06:10 +0000
Message-ID: <417985.rc2156636663@nixpkgs.nixlore.dev>
In-Reply-To: <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.patch.6f6eb93373d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2156636663
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +  x11basic,
> +}:
> +stdenv.mkDerivation rec {
> +  name = "foxglove-studio-${version}";
> +  version = "2.29.1";
> +
> +  src = fetchurl {
> +    url = "https://get.foxglove.dev/desktop/v${version}/foxglove-studio-${version}-linux-amd64.deb";

```suggestion
    url = "https://get.foxglove.dev/desktop/v${finalAttrs.version}/foxglove-studio-${finalAttrs.version}-linux-amd64.deb";
```
