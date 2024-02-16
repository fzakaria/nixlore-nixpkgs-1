From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia-desktop-bin: init at 2.1.4
Date: Fri, 16 Feb 2024 23:02:11 +0000
Message-ID: <288653.rc1493058531@nixpkgs.nixlore.dev>
In-Reply-To: <288653.patch.bf4fc78e23a6@nixpkgs.nixlore.dev>
References: <288653@nixpkgs.nixlore.dev> <288653.patch.bf4fc78e23a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288653#discussion_r1493058531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chia-desktop-bin/package.nix b/pkgs/by-name/ch/chia-desktop-bin/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "chia-desktop-bin";
> +  version = "2.1.4";
> +
> +  src =
> +    if stdenv.hostPlatform.system == "aarch64-linux" then

This should be using an attrset because if a system is not aarch64-linux, does not mean it is x86_64-linux.
