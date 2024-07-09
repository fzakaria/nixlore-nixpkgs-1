From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-24.05] keycloak: 24.0.5 -> 25.0.6
Date: Tue, 09 Jul 2024 18:44:56 +0000
Message-ID: <323480.rc1671004886@nixpkgs.nixlore.dev>
In-Reply-To: <323480.patch.1c550f14bd04@nixpkgs.nixlore.dev>
References: <323480@nixpkgs.nixlore.dev> <323480.patch.1c550f14bd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323480#discussion_r1671004886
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

Looks like this needs to be 
```suggestion
, extraFeatures ? [ "hostname-v1" ]
```
