From: "elratt0r" <elratt0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] cockpit: 328 -> 331
Date: Sun, 05 Jan 2025 20:03:54 +0000
Message-ID: <369266.rc1903331535@nixpkgs.nixlore.dev>
In-Reply-To: <369266.rc1903323103@nixpkgs.nixlore.dev>
References: <369266@nixpkgs.nixlore.dev> <369266.rc1903323103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369266#discussion_r1903331535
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

> Would just defining the option override the default value?

I'm literally trying that right now but can't figure out how to replace a unit. At least parallel listen works:

Result is:
```
● cockpit.socket - Cockpit Web Service Socket
     Loaded: loaded (/etc/systemd/system/cockpit.socket; enabled; preset: ignored)
    Drop-In: /nix/store/zsicp9wcwffmmpnn06z8qfi3w81c2lyj-system-units/cockpit.socket.d
             └─overrides.conf
     Active: active (listening) since Sun 2025-01-05 20:47:30 CET; 6min ago
 Invocation: 92510537e8944b228fd567a9a9b2b5de
   Triggers: ● cockpit.service
       Docs: man:cockpit-ws(8)
             man:cockpit-ws(8)
     Listen: [::]:9090 (Stream)
             [::]:80 (Stream)
```

with:
```
  systemd.sockets."cockpit" = {
    socketConfig = {
      ListenStream = 80;
    };
  };
```
