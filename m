From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] cockpit: 328 -> 331
Date: Sun, 05 Jan 2025 19:20:53 +0000
Message-ID: <369266.rc1903325650@nixpkgs.nixlore.dev>
In-Reply-To: <369266.rc1903323103@nixpkgs.nixlore.dev>
References: <369266@nixpkgs.nixlore.dev> <369266.rc1903323103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369266#discussion_r1903325650
X-GitHub-Login: lucasew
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

Would just defining the option override the default value?
