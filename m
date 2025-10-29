From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Wed, 29 Oct 2025 00:24:36 +0000
Message-ID: <375635.rc2471422671@nixpkgs.nixlore.dev>
In-Reply-To: <375635.rc2403893875@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev> <375635.rc2403893875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#discussion_r2471422671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
> @@ -216,11 +234,24 @@ in
> [...]
> +      wantedBy = [ "sockets.target" ];
> +      listenStreams = [
> +        cfg.daemon.settings.LocalSocket
> +      ];
> +      socketConfig = {
> +        SocketUser = clamavUser;
> +        SocketGroup = clamavGroup;
> +      };

Is this resolved?
