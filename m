From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Tue, 18 Nov 2025 08:57:02 +0000
Message-ID: <410533.rc2536948211@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2534336260@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2534336260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2536948211
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -520,6 +546,26 @@ in
> [...]
> +        };
> +
> +        destination d_librenms {
> +          program("${libreNMSSyslogWrapper}/bin/librenms-syslog" template ("''$HOST||''$FACILITY||''$PRIORITY||''$LEVEL||''$TAG||''$R_YEAR-''$R_MONTH-''$R_DAY ''$R_HOUR:''$R_MIN:''$R_SEC||''$MSG||''$PROGRAM\n") template-escape(yes));
> +        };
> +
> +        log {
> +          source(s_net);

Looks like something from syslog-ng: https://github.com/librenms/librenms/pull/15521
