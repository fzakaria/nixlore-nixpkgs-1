From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 17:15:35 +0000
Message-ID: <333923.rc1759769054@nixpkgs.nixlore.dev>
In-Reply-To: <333923.patch.8115bafc7417@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.patch.8115bafc7417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759769054
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -174,6 +183,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "--cross-prefix=${stdenv.cc.targetPrefix}"
>      (lib.enableFeature guestAgentSupport "guest-agent")
>    ] ++ lib.optional numaSupport "--enable-numa"
> +    # plugins are necessarily shared libraries
> +    ++ lib.optional stdenv.hostPlatform.isStatic "--disable-plugins"

Can you please use `enableFeature` for newly added options?
