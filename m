From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bees: sync service configuration with upstream
Date: Sat, 01 Mar 2025 14:12:22 +0000
Message-ID: <348054.rc1976427246@nixpkgs.nixlore.dev>
In-Reply-To: <348054.patch.71204983bd21@nixpkgs.nixlore.dev>
References: <348054@nixpkgs.nixlore.dev> <348054.patch.71204983bd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348054#discussion_r1976427246
X-GitHub-Login: FliegendeWurst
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

I think you need to override this, too.
