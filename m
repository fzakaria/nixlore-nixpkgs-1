From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Tue, 24 Jun 2025 11:21:23 +0000
Message-ID: <419493.c2999938088@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-2999938088
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, so the next question I have is what problem this solves. My mental model is that if systemd is in use, D-Bus activation won't be, because D-Bus will instead get systemd to spawn new services. What's the advantage, on systems with systemd, of using dbus-update-activation-enviornment over systemctl?

![image](https://github.com/user-attachments/assets/32478a7f-84cb-40d9-817e-c56d35851adf)

I used `dbus-update-activation-environment` in the PR sent upstream mainly for systems without systemd. If systemd isn't present, then at the very least, dbus is running and the environment variables can be updated. If systemd is present, the `--systemd` flag updates it for systemd too. So it was more appropriate for upstream. But that's not _necessary_ for inclusion in nixpkgs.

I forgot that systemd is basically a hard requirement for `nix` (at least in a practical purpose and we--the COSMIC team--don't support darwin, I hope). Considering that, we are indifferent to `dbus-update-activation-environment --systemd` and `systemctl --user import-environment`. The actual fix is to not specify any variables and import _all_ environment variables from current environment into the user's session.

And given that the `start-cosmic` script doesn't export any conflicting variables' values (or does anything else problematic with environment variables), the environment of the script is okay to import variables from.

I have captured the logs from an ISO with this patch: [journalctl.log](https://github.com/user-attachments/files/20882580/journalctl.log)

`grep` for `dbus-update-activation-environment` to see which variables were imported and with which value.
