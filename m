From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: add systemd-run to switch-to-configuration
Date: Tue, 25 Feb 2025 12:01:31 +0000
Message-ID: <380918.rc1969630272@nixpkgs.nixlore.dev>
In-Reply-To: <380918.rc1969433529@nixpkgs.nixlore.dev>
References: <380918@nixpkgs.nixlore.dev> <380918.rc1969433529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380918#discussion_r1969630272
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -575,8 +591,21 @@ def switch_to_configuration(
> [...]
> +    )
> +    cmd = []
> +    if not r.returncode:
> +        logger.debug(
> +            "skipping systemd-run to switch configuration since systemd is "
> +            + "not working in target host"
> +        )
> +        cmd = SWITCH_TO_CONFIGURATION_CMD_PREFIX

Nice catch. Thankfully the logic was correct (it would be really painfull to fix all tests again), it is just the debug log that was wrong.
