From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Sat, 04 Oct 2025 10:16:31 +0000
Message-ID: <375635.rc2403893875@nixpkgs.nixlore.dev>
In-Reply-To: <375635.patch.1c64432009db@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev> <375635.patch.1c64432009db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#discussion_r2403893875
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

By default the socket is world-accessible.
I'm not a heavy clamav user but in my experiments restricting the access to the socket to clamav user and group still makes it work.

```suggestion
      socketConfig = {
        SocketUser = clamavUser;
        SocketGroup = clamavGroup;
        SocketMode = "0660";
      };
```
