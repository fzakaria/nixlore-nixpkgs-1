From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 00:25:02 +0000
Message-ID: <276866.rc1454250337@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453643774@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453643774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1454250337
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +    };
> +  };
> +
> +  mkJobUnits =
> +    name: job:
> +    [
> +      {
> +        name = "bupstash_prehook-${name}";

The idea is to prevent name clashing if someone has the brilliant idea to call their backup `prehook`, but as we only have a target and a timer with the short name it should be fine to use a dash
