From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: Fix on Darwin.
Date: Mon, 06 Jan 2025 16:05:03 +0000
Message-ID: <366625.rc1904338116@nixpkgs.nixlore.dev>
In-Reply-To: <366625.rc1904337672@nixpkgs.nixlore.dev>
References: <366625@nixpkgs.nixlore.dev> <366625.rc1904337672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366625#discussion_r1904338116
X-GitHub-Login: NickCao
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

The same applies for tinycdb
