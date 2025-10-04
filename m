From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Sat, 04 Oct 2025 12:19:28 +0000
Message-ID: <375635.rc2403943527@nixpkgs.nixlore.dev>
In-Reply-To: <375635.rc2403893875@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev> <375635.rc2403893875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#discussion_r2403943527
X-GitHub-Login: nbdd0121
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

This is intended. ClamAV's upstream file doesn't contain this: https://github.com/Cisco-Talos/clamav/blob/518af0a5685f42dcaac5e784d67e751c7c778199/clamd/clamav-daemon.socket.in and also the default `LocalSocketMode` in clamd.conf is world-accessible too.

The design of daemon is that it allows any user (by default) to submit files for scanning, and clamav user is a very restricted user that cannot do much even if the scanner contains a vulnerability and is compromised. And this is better than having user scan with using their own user/group which can be more damaging.

Make this 0660 would prevent normal users from being able to scan files. It only works for clamonacc because clamonacc needs to run as root.
