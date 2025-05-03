From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Sat, 03 May 2025 12:19:32 +0000
Message-ID: <329496.c2848601748@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-2848601748
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also tried it with my nixos-24.11 + sway setup, it works perfectly there as well if you override the `pkgs.lemurs` to refer to 0.4.0 and replace the `systemd.services.display-manager.unitConfig = { .. }` with

```nix
enable = true;
wants = [ "systemd-user-sessions.service" ];
after = [
 "systemd-user-sessions.service"
 "getty@tty${toString cfg.vt}.service"
 "plymouth-quit-wait.service"
];
conflicts = [
  "getty@tty${toString cfg.vt}.service" 
];
```

Thank you very much, everyone! This allows me to use lemurs on my work-pc again :smile:
