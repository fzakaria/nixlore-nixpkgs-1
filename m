From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 26 Nov 2024 18:25:04 +0000
Message-ID: <341598.rc1859047624@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1859047624
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,230 @@
> [...]
> +        SupplementaryGroups = lib.strings.concatStringsSep " " cfg.supplementaryGroups;
> +
> +        StateDirectory = "crab-hole";
> +        WorkingDirectory = "/var/lib/crab-hole";
> +
> +        ExecStart = lib.getExe cfg.package;
> +
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";

AmbientCapabilities is enough, and CAP_NET_BIND_SERVICE is only needed when binding to a protected port (<1024)
