From: "elratt0r" <elratt0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] cockpit: 328 -> 331
Date: Sun, 05 Jan 2025 19:01:29 +0000
Message-ID: <369266.rc1903323103@nixpkgs.nixlore.dev>
In-Reply-To: <369266.patch.bef2bd9e177b@nixpkgs.nixlore.dev>
References: <369266@nixpkgs.nixlore.dev> <369266.patch.bef2bd9e177b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369266#discussion_r1903323103
X-GitHub-Login: elratt0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -53,171 +53,8 @@ in {
> [...]
> -    systemd.sockets."cockpit" = {
> -      unitConfig = {
> -        Description = "Cockpit Web Service Socket";
> -        Documentation = "man:cockpit-ws(8)";
> -        Wants = "cockpit-motd.service";
> -      };
> -      socketConfig = {
> -        ListenStream = cfg.port;

Here's where the port get's set
