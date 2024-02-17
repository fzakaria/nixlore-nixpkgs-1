From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: update redis host and port configurations
Date: Sat, 17 Feb 2024 18:53:43 +0000
Message-ID: <289582.rc1493387183@nixpkgs.nixlore.dev>
In-Reply-To: <289582.patch.8730a7e8d88e@nixpkgs.nixlore.dev>
References: <289582@nixpkgs.nixlore.dev> <289582.patch.8730a7e8d88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289582#discussion_r1493387183
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -90,6 +90,10 @@ let
>      SystemCallArchitectures = "native";
>    };
>  
> +  commonServices = lib.optional redisActuallyCreateLocally "redis-mastodon.service"

```suggestion
  # Services that all Mastodon units After= and Requires= on
  commonServices = lib.optional redisActuallyCreateLocally "redis-mastodon.service"
```

Can we have an explaining comment for this?
