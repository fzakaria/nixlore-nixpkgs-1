From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-24.05] keycloak: 24.0.5 -> 25.0.6
Date: Thu, 11 Jul 2024 10:52:27 +0000
Message-ID: <323480.rc1673814820@nixpkgs.nixlore.dev>
In-Reply-To: <323480.rc1671004886@nixpkgs.nixlore.dev>
References: <323480@nixpkgs.nixlore.dev> <323480.rc1671004886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323480#discussion_r1673814820
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
> @@ -7,7 +7,7 @@
>  , callPackage
>  , confFile ? null
>  , plugins ? [ ]
> -, extraFeatures ? [ ]
> +, extraFeatures ? [ "hostname:v1" ]

It's failing [here](https://github.com/keycloak/keycloak/blob/25.0.1/quarkus/runtime/src/main/java/org/keycloak/quarkus/runtime/hostname/DefaultHostnameProvider.java#L310), might need to set `hostname-port`?
