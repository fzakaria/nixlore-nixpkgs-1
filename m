From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bees: sync service configuration with upstream
Date: Sat, 01 Mar 2025 14:32:01 +0000
Message-ID: <348054.rc1976429934@nixpkgs.nixlore.dev>
In-Reply-To: <348054.rc1976427246@nixpkgs.nixlore.dev>
References: <348054@nixpkgs.nixlore.dev> <348054.rc1976427246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348054#discussion_r1976429934
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -99,25 +98,10 @@ in
>              ];
>              configOptsStr = lib.escapeShellArgs configOpts;
>            in
> -          {
> -            # Values from https://github.com/Zygo/bees/blob/v0.6.5/scripts/beesd@.service.in
> -            ExecStart = "${pkgs.bees}/bin/bees-service-wrapper run ${configOptsStr} -- --no-timestamps ${lib.escapeShellArgs fs.extraOptions}";
> -            ExecStopPost = "${pkgs.bees}/bin/bees-service-wrapper cleanup ${configOptsStr}";

No, the kernel takes care of this now due to the namespace (see the commit message). In fact the script would fail as the filesystem is not mounted in the root namespace.
