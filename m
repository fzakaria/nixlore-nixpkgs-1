From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: add autologin support
Date: Fri, 04 Apr 2025 09:39:02 +0000
Message-ID: <395741.rc2028467889@nixpkgs.nixlore.dev>
In-Reply-To: <395741.rc2028459107@nixpkgs.nixlore.dev>
References: <395741@nixpkgs.nixlore.dev> <395741.rc2028459107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395741#discussion_r2028467889
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -35,6 +36,10 @@ in
>            user = "cosmic-greeter";
>            command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe cfg.package}'';
>          };
> +        initial_session = lib.mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
> +          user = cfgAutoLogin.user;
> +          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${lib.getExe pkgs.cosmic-session}'';

I'm fine either way, it forces consistency, which I like. But personally, I only use a let-in block when the variable is used 3 or more times.

There's only two possible declarations for a session in greetd. One for the login session and another for autologin. So didn't add a let-in block this time.

Is this something we are/should be enforcing?
