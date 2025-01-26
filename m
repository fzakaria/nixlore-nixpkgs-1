From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netatalk: 3.1.19 -> 4.1.1
Date: Sun, 26 Jan 2025 21:40:57 +0000
Message-ID: <375412.rc1929878050@nixpkgs.nixlore.dev>
In-Reply-To: <375412.patch.d6ac52440b52@nixpkgs.nixlore.dev>
References: <375412@nixpkgs.nixlore.dev> <375412.patch.d6ac52440b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375412#discussion_r1929878050
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
> @@ -13,29 +13,33 @@
> [...]
> -
>    nativeBuildInputs = [
> -    autoreconfHook
>      pkg-config
> +    meson
> +    ninja
> +    file
>      perl

Please also put a `perl` in buildInputs, it ends up being used at runtime.
If it is only in native inputs cross builds get the wrong perl.

(If perl is not used at build time, remove it from nativeBuildInputs)
