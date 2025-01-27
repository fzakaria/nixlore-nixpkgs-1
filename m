From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Mon, 27 Jan 2025 20:57:46 +0000
Message-ID: <374070.rc1931179599@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923010394@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923010394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1931179599
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,141 @@
> [...]
> +      type = types.path;
> +      default = "/var/lib/recyclarr";
> +      description = "Working directory for recyclarr.";
> +    };
> +
> +    schedule = mkOption {
> +      type = types.str;
> +      default = "*-*-* 04:00:00"; # Every day at 4 AM

After searching for examples, I only found [restic](https://github.com/NixOS/nixpkgs/blob/b8228735c965c9dd1356bb8725a34c24b2574844/nixos/modules/services/backup/restic.nix#L141) pursuing this approach. Other services typically expect just the interval, for simplicity, I would suggest keeping the current option definition. WDYT?
