From: "kubeliv" <kubeliv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: Fix on Darwin.
Date: Tue, 07 Jan 2025 01:15:21 +0000
Message-ID: <366625.rc1904793760@nixpkgs.nixlore.dev>
In-Reply-To: <366625.rc1904337672@nixpkgs.nixlore.dev>
References: <366625@nixpkgs.nixlore.dev> <366625.rc1904337672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366625#discussion_r1904793760
X-GitHub-Login: kubeliv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
> @@ -61,26 +66,29 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.enableFeature true "reproducible")
>      (lib.enableFeature true "tools")
>      (lib.enableFeature true "ixfrdist")
> -    (lib.enableFeature true "systemd")
> +    (lib.enableFeature stdenv.hostPlatform.isLinux "systemd")

Thank you for your suggestions, I added them.
