From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Thu, 02 Jan 2025 10:49:41 +0000
Message-ID: <365493.rc1900751410@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1900357199@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1900357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1900751410
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/fluent-bit.nix b/nixos/modules/services/monitoring/fluent-bit.nix
> @@ -0,0 +1,109 @@
> [...]
> +        {
> +          DynamicUser = true;
> +          # See https://nixos.org/manual/nixos/stable#sec-logging.
> +          SupplementaryGroups = "systemd-journal";
> +          ExecStart = builtins.concatStringsSep " " [
> +            "${cfg.package}/bin/fluent-bit"
> +            "--config ${configurationFile}"
> +          ];

> (unless passthru changes don't cause rebuilds)

They do no cause rebuilds. Using `lib.getExe` in NixOS modules is fine.
