From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Thu, 17 Jul 2025 19:31:50 +0000
Message-ID: <424934.rc2214133003@nixpkgs.nixlore.dev>
In-Reply-To: <424934.rc2211949073@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev> <424934.rc2211949073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#discussion_r2214133003
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vlagent.nix b/nixos/modules/services/monitoring/vlagent.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +        `vlagent` is a tiny agent which helps you collect logs from various sources and store them in VictoriaLogs .
> +      '';
> +    };
> +
> +    package = lib.mkPackageOption pkgs "vlagent" { };
> +
> +    remoteWrite = {

we shouldnt add all options, tho i agree with you that that special option is quite useful for a robust setup as by unlimited disk usage here (if disk is very small) if the server instance is not available.
having it as an option might lead users to think about limiting that w/o digging into all docs.
