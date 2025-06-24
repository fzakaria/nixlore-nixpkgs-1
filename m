From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Tue, 24 Jun 2025 12:08:12 +0000
Message-ID: <419493.c3000086507@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3000086507
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got the user environment in systemd using `systemctl --user show-environment` for 
no changes to `start-cosmic`:  [before-improvements.log](https://github.com/user-attachments/files/20883381/before-improvements.log)
only using `dbus-update-activation-environment --all --verbose --systemd` [dbus-update-activation-env.log](https://github.com/user-attachments/files/20883386/dbus-update-activation-env.log)
only using `systemctl --user import-environment`: [systemctl-import-env.log](https://github.com/user-attachments/files/20883388/systemctl-import-env.log)

Last two files are identical except for the minor change in the nix store path for `DCONF_PROFILE`, and `XDG_DATA_DIRS` and that `_` pointing to the command importing these environment variables.

And, as expected, `before-improvements.log` has missing variables, mainly `GDK_BACKEND`, `_JAVA_AWT_WM_NONREPARENTING`, `MOZ_ENABLE_WAYLAND`, `PATH`, `SSH_ASKPASS` and `XCURSOR_THEME`.
