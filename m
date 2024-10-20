From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wivrn: 0.19 -> 0.20
Date: Sun, 20 Oct 2024 16:37:55 +0000
Message-ID: <349910.c2425108264@nixpkgs.nixlore.dev>
In-Reply-To: <349910@nixpkgs.nixlore.dev>
References: <349910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349910#issuecomment-2425108264
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been keeping up to date in my flake repository: https://github.com/PassiveLemon/lemonake/tree/master/pkgs/wivrn
Would you mind updating the PR with these? Ignore the missing sources/versions, that's just how the repository is designed.

Also here's a message from Xytovl:
When you plan to update to 0.20, there's quite a few changes related to build:
* the default IPC socket path has been changed to `$XDG_RUNTIME_DIR/wivrn/comp_ipc`, note the change from `_` to `/`, this can be overriden at compile time by setting `XRT_IPC_MSG_SOCK_FILENAME` but I do not recommend it as it may cause issues with inconsistent docs.
* There is now a GUI with `WIVRN_BUILD_DASHBOARD`, which adds an additional dependency on qt, has a `.desktop` file. `WIVRN_CHECK_CAPSYSNICE` compile option adds check in gui for cap_sys_nice, you can safely set it to off if nix takes care of it
* Configuration is now smarter: it is possible to omit encoder, codec or group in the encoders array and it will have a sensible value (hardware encoder, best quality codec supported by headset + encoder, grouping encoders of the same type together)
* monado patches have changed (make sure your list is up to date), `WIVRN_USE_SYSTEMD` is no longer necessary for reliable application autostart feature.

The link I provided above covers the dashboard and the monado patches, but the smarter configuration and IPC socket path are not relevant to the package/module so those can be disregarded.
