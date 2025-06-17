From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi-daemon: add dependency to ensure `/run/avahi-daemon` is created before socket activation
Date: Tue, 17 Jun 2025 19:26:46 +0000
Message-ID: <417635.rc2153021331@nixpkgs.nixlore.dev>
In-Reply-To: <417635.patch.976c65ae624d@nixpkgs.nixlore.dev>
References: <417635@nixpkgs.nixlore.dev> <417635.patch.976c65ae624d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417635#discussion_r2153021331
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -323,6 +323,10 @@ in
>        description = "Avahi mDNS/DNS-SD Stack Activation Socket";
>        listenStreams = [ "/run/avahi-daemon/socket" ];
>        wantedBy = [ "sockets.target" ];
> +      after = [
> +        # Ensure that `/run/avahi-daemon` ownered by `avahi` is created by `systemd.tmpfiles.rules` before the `avahi-daemon.socket`, otherwise `avahi-daemon.socket` will automatically create it ownered by `root`, which will cause `avahi-daemon.service` to fail.

There is a spelling error in the comment: 'ownered' should be corrected to 'owned'.
```suggestion
        # Ensure that `/run/avahi-daemon` owned by `avahi` is created by `systemd.tmpfiles.rules` before the `avahi-daemon.socket`, otherwise `avahi-daemon.socket` will automatically create it owned by `root`, which will cause `avahi-daemon.service` to fail.
```
