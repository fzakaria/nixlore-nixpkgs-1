From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] nixos/deconz: delay signalling service readiness until it's actually up
Date: Thu, 18 Apr 2024 05:12:19 +0000
Message-ID: <304889.rc1569986560@nixpkgs.nixlore.dev>
In-Reply-To: <304889.patch.23af0841d066@nixpkgs.nixlore.dev>
References: <304889@nixpkgs.nixlore.dev> <304889.patch.23af0841d066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304889#discussion_r1569986560
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/deconz.nix b/nixos/modules/services/networking/deconz.nix
> @@ -93,6 +93,13 @@ in
>          # be garbage collected. Ensure the file gets "refreshed" on every start.
>          rm -f ${stateDir}/.local/share/dresden-elektronik/deCONZ/zcldb.txt
>        '';
> +      postStart = ''
> +        # Delay signalling service readiness until it's actually up.
> +        while ! "${lib.getExe pkgs.curl}" -sSfl -o /dev/null "http://${cfg.listenAddress}:${toString cfg.httpPort}"; do

That `curl -l` option should be `-L`.
