From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Wed, 23 Apr 2025 15:06:05 +0000
Message-ID: <399426.rc2056275213@nixpkgs.nixlore.dev>
In-Reply-To: <399426.rc2055993804@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev> <399426.rc2055993804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#discussion_r2056275213
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4164,9 +4164,9 @@ with pkgs;
> [...]
>    corepack = hiPrio corepack_22;
>  
> -  nodejs_18 = callPackage ../development/web/nodejs/v18.nix { };
> -  nodejs-slim_18 = callPackage ../development/web/nodejs/v18.nix { enableNpm = false; };
> -  corepack_18 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_18; });
> +  nodejs_18 = throw "Node.js 18.x has reached End-Of-Life and has been removed";
> +  nodejs-slim_18 = throw "Node.js 18.x has reached End-Of-Life and has been removed";
> +  corepack_18 = throw "Node.js 18.x has reached End-Of-Life and has been removed";

I'm removing this in https://github.com/NixOS/nixpkgs/pull/401126, let me know if you think it should be addressed before that
