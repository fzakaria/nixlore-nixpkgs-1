From: "elratt0r" <elratt0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] cockpit: 328 -> 331
Date: Fri, 17 Jan 2025 22:31:05 +0000
Message-ID: <369266.rc1920832279@nixpkgs.nixlore.dev>
In-Reply-To: <369266.rc1903323103@nixpkgs.nixlore.dev>
References: <369266@nixpkgs.nixlore.dev> <369266.rc1903323103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369266#discussion_r1920832279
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

Okay, took me some time to figure this out with systemd:
```
  systemd.sockets.cockpit.listenStreams = [
    ""
    "80"
  ];
```
works:
```
● cockpit.socket - Cockpit Web Service Socket
     Loaded: loaded (/etc/systemd/system/cockpit.socket; enabled; preset: ignored)
    Drop-In: /nix/store/bvpz6bbxskv25jd89mvi80a5wnkbgaf7-system-units/cockpit.socket.d
             └─overrides.conf
     Active: active (listening) since Fri 2025-01-17 22:22:21 CET; 1h 3min ago
 Invocation: f2514e012c2f4e7b9826973283a48f6a
   Triggers: ● cockpit.service
       Docs: man:cockpit-ws(8)
     Listen: [::]:80 (Stream)
```
