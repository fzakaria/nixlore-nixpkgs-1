From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish75: init at 7.5.0
Date: Fri, 03 May 2024 15:24:36 +0000
Message-ID: <308604.rc1589357579@nixpkgs.nixlore.dev>
In-Reply-To: <308604.rc1589153546@nixpkgs.nixlore.dev>
References: <308604@nixpkgs.nixlore.dev> <308604.rc1589153546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308604#discussion_r1589357579
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -61,4 +61,9 @@ in
>      version = "7.4.3";
>      hash = "sha256-655DUH+Dbu8uMoAtRt08+S7KPVR7pLZA/aWbQHzbG4g=";
>    };
> +  # EOL 2025-03-15

We do not really have the possibility, we will have to live with `varnish74` during the lifetime of 24.05. From best to worst case scenario:
1. No security issue is identified between the varnish74 EOL and 24.05 EOL, all is good :smile: 
2. A security issue is identified between the varnish74 EOL and 24.05 EOL but we can backport the fix
3. A security issue is identified between the varnish74 EOL and 24.05 EOL and backporting the fix is not possible: we will have to tag the package with `knownVulnerabilities`, users will need to choose if the risk is acceptable from them and allowlist the package or upgrade to `varnish75` (which anyway they will need to do not so far in the future).
