From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Mon, 20 Oct 2025 23:39:51 +0000
Message-ID: <393891.rc2446383822@nixpkgs.nixlore.dev>
In-Reply-To: <393891.rc2445071228@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev> <393891.rc2445071228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#discussion_r2446383822
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  darwinSupport ? false,

To clarify, in this package `hostPlatform` is `x86_64-windows` because it runs under WINE (hence the flag darwinSupport instead of just using `stdenv.hostPlatform.isDarwin`).
