From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: initialize COSMIC session properly with autologin
Date: Fri, 30 May 2025 14:18:17 +0000
Message-ID: <412238.rc2116018960@nixpkgs.nixlore.dev>
In-Reply-To: <412238.patch.3a9ba93a8634@nixpkgs.nixlore.dev>
References: <412238@nixpkgs.nixlore.dev> <412238.patch.3a9ba93a8634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412238#discussion_r2116018960
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -33,7 +33,7 @@ in
>          };
>          initial_session = lib.mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
>            user = cfgAutoLogin.user;
> -          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${lib.getExe pkgs.cosmic-session}'';
> +          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${pkgs.cosmic-session}/bin/start-cosmic'';

```suggestion
          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${lib.getExe' pkgs.cosmic-session "start-cosmic"}'';
```
