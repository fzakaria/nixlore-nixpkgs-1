From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Tue, 17 Dec 2024 21:56:50 +0000
Message-ID: <366007.rc1889279735@nixpkgs.nixlore.dev>
In-Reply-To: <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1889279735
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  xorg,
> +}:
> +stdenv.mkDerivation rec {
> +  name = "foxglove-studio";
> +  version = "2.18.1";
> +
> +  src = fetchurl {
> +    url = "https://get.foxglove.dev/desktop/latest/foxglove-studio-latest-linux-amd64.deb?_gl=1*14ju825*_gcl_au*NzYzMDc1MzM1LjE3MzM4NTg1ODk.";

1. The trailing `?_gl=` part looks like tracking junk that shouldn't be needed (I'll be very surprised if it is)
2. Use a versioned download link instead
3. `aarch64-linux` and `{x86_64,aarch64}-darwin` are also supported — could you support them also?

```suggestion
    url = "https://get.foxglove.dev/desktop/v${finalAttrs.version}/foxglove-studio-latest-linux-amd64.deb";
```
