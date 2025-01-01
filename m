From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Wed, 01 Jan 2025 20:18:39 +0000
Message-ID: <365493.rc1900455669@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1900357199@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1900357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1900455669
X-GitHub-Login: commiterate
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

Is it kosher rely on a package's `meta.mainProgram` for NixOS modules (what [`lib.getExe`](https://github.com/NixOS/nixpkgs/blob/4f8d7631e25305d47ef6c9c47f2527dd6871017a/lib/meta.nix#L433-L438) does)?

I was told no in another PR for attributes that are part of the package's own derivation (e.g. the version check program).

https://github.com/NixOS/nixpkgs/pull/338276#discussion_r1895203924

In this case a module change as a result of a meta change might cause a rebuild because the NixOS module test is part of the package derivation under `passthru.tests` (unless `passthru` changes don't cause rebuilds).
