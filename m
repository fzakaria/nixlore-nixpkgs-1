From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Tue, 07 Oct 2025 08:17:28 +0000
Message-ID: <375635.rc2409801927@nixpkgs.nixlore.dev>
In-Reply-To: <375635.rc2403893875@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev> <375635.rc2403893875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#discussion_r2409801927
X-GitHub-Login: zarelit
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

I am worried about [users being able to shutdown clamd using netcat](https://github.com/Cisco-Talos/clamav/issues/922). There is a fix [merged in the main branch](https://github.com/Cisco-Talos/clamav/pull/1502) but it will be available from 1.5.0 only. Systemd will *not* restart any unit and it actually just disables the antivirus.

I don't know at this point if we should keep the socket open and document the pitfall (e.g. release notes) or else. Any opinion about this @nbdd0121 @SuperSandro2000 ?

Since most of the distributions out there ship like this and the user must tailor clamd to its needs anyway, I would be inclined to keep the upstream default until 1.5.0 has been released, only then set `EnableShutdownCommand = false`
