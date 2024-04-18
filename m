From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensu-go-backend: 6.9.2 -> 6.11.0
Date: Thu, 18 Apr 2024 15:38:29 +0000
Message-ID: <303488.rc1570991197@nixpkgs.nixlore.dev>
In-Reply-To: <303488.patch.66904f8e999f@nixpkgs.nixlore.dev>
References: <303488@nixpkgs.nixlore.dev> <303488.patch.66904f8e999f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303488#discussion_r1570991197
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/sensu-go/default.nix b/pkgs/servers/monitoring/sensu-go/default.nix
> @@ -1,22 +1,29 @@
> [...]
> +      shortRev = "9587df6"; # for internal version info
>  
>        src = fetchFromGitHub {
>          owner = "sensu";
>          repo = "sensu-go";
>          rev = "v${version}";
> -        sha256 = "sha256-Xd15fkoSmQXbkyEMsBvc8ewLvn+wlsZoclfDjarp1FQ=";
> +        sha256 = "sha256-Vcay8vUYLjV65g526btQX0+m5n/cRocIKx7C2LuWeP4=";

**optional**: Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
