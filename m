From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbirdPackages.thunderbird-102: convert to a `throw`
Date: Fri, 10 May 2024 10:03:10 +0000
Message-ID: <308820.rc1596554094@nixpkgs.nixlore.dev>
In-Reply-To: <308820.rc1596547434@nixpkgs.nixlore.dev>
References: <308820@nixpkgs.nixlore.dev> <308820.rc1596547434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308820#discussion_r1596554094
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -3,44 +3,7 @@
> [...]
> -    };
> -  }).override {
> -    geolocationSupport = false;
> -    webrtcSupport = false;
> -
> -    pgoSupport = false; # console.warn: feeds: "downloadFeed: network connection unavailable"
> -  };
> +  thunderbird-102 = throw "Thunderbird 102 support ended in September 2023";

1. It's just what the convention in Nixpkgs is.  top-level throws go in aliases.nix, which isn't included if allowAliases is set to false, and it's nice to not have that be surprisingly different for non-top-level ones.
2. It makes it so that there's a way to bulid a whole package set at once, even if it contains throws — `nix-build -A thunderbirdPackages --arg config '{allowAliases = false;}'`.
