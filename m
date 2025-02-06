From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 06 Feb 2025 22:52:36 +0000
Message-ID: <379731.rc1945584909@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944583438@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944583438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1945584909
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,30 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ pkgs.gcr_4 ];
> +
> +    environment.extraInit = ''
> +      if [ -z "$SSH_AUTH_SOCK" -a -n "$XDG_RUNTIME_DIR" ]; then

> That sounds to me like a bug in Cosmic packaging then.

This does not have to do with COSMIC or COSMIC packaging. COSMIC actually [does import systemd user manager env](https://github.com/pop-os/cosmic-session/blob/6e48e124434e394683b0048a9c0f2f5fca562189/src/systemd.rs#L52-L65) specifically to solve issues like this (iirc similarly to KDE Plasma) and using the standard COSMIC launcher does not exhibit any issue when `SSH_AUTH_SOCK` is set in the systemd user manager but not in the wider user session

> systemd should start [default.target](https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#default.target1), which should start this service and then the DE, the latter should, as a child process, automatically inherit the environment

Most compositors/DEs do not run as systemd units (though some launch applications, for example a terminal emulator, via systemd units -- that is not universal though)

> we should find out what is wrong in its activation sequence and fix that

As far as I can tell, there is nothing wrong with the activation sequence. The `environment.extraInit` is just applying the variable to the entire user session instead of just to spawned processes of systemd user manager

Is ensuring the user session as a whole has the variable set (in parallel to the .socket unit setting it in the user manager) causing issues?
