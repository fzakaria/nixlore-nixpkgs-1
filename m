From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] :house_with_garden: Home Assistant Refresh
Date: Mon, 30 Sep 2024 17:53:50 +0000
Message-ID: <340251.rc1781541985@nixpkgs.nixlore.dev>
In-Reply-To: <340251.patch.517621844077@nixpkgs.nixlore.dev>
References: <340251@nixpkgs.nixlore.dev> <340251.patch.517621844077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340251#discussion_r1781541985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -691,8 +704,14 @@ in {
> [...]
> +        ExecStart = escapeSystemdExecArgs ([
> +          (lib.getExe package)
> +          "--config" cfg.configDir
> +        ] ++ cfg.extraArgs);
> +        ExecReload = (escapeSystemdExecArgs [
> +          (lib.getExe' pkgs.coreutils "kill")
> +          "-HUP"
> +        ]) + " $MAINPID";

The escapeSystemdExecArgs is superfluous here as the input is not user controlled and will never escape something.
