From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serigy: init at 1.1
Date: Thu, 22 May 2025 11:38:33 +0000
Message-ID: <409654.c2900900591@nixpkgs.nixlore.dev>
In-Reply-To: <409654@nixpkgs.nixlore.dev>
References: <409654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409654#issuecomment-2900900591
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is limitation of environment variables. Unless environment is explicitly passed to an `exec`-class function, child programs will inherit the environment from parent. So in this case, most likely GNOME Shell or the terminal emulator leaks the `GI_TYPELIB_PATH` variable.

One way to work around it would be having systemd start the child process (e.g. by calling `systemd-run`), then it would inherit the activation environment. I believe GNOME Terminal did that in the past but not sure what the state is now.

Either way, packages are expected to work independent of environment where practical.

I recommend testing them with `GI_TYPELIB_PATH=` and perhaps other variables used by the [wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh) unset.
