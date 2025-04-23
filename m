From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: fix aliases
Date: Wed, 23 Apr 2025 15:11:39 +0000
Message-ID: <401126.rc2056285436@nixpkgs.nixlore.dev>
In-Reply-To: <401126.patch.358fb704bac4@nixpkgs.nixlore.dev>
References: <401126@nixpkgs.nixlore.dev> <401126.patch.358fb704bac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401126#discussion_r2056285436
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4165,10 +4165,6 @@ with pkgs;
>    nodejs-slim = nodejs-slim_22;
>    corepack = hiPrio corepack_22;
>  
> -  nodejs_18 = throw "Node.js 18.x has reached End-Of-Life and has been removed";
> -  nodejs-slim_18 = throw "Node.js 18.x has reached End-Of-Life and has been removed";
> -  corepack_18 = throw "Node.js 18.x has reached End-Of-Life and has been removed";

In general we want to keep aliases for removed packages for at least 1 (2?) stable releases. So instead of removing you should move those aliases to the `aliases.nix` file.
