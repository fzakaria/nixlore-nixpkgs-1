From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Resizing Rio window crashes GNOME
Date: Thu, 30 Nov 2023 20:59:24 +0000
Message-ID: <271214.c1834551739@nixpkgs.nixlore.dev>
In-Reply-To: <271214@nixpkgs.nixlore.dev>
References: <271214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271214#issuecomment-1834551739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce.

What Nixpkgs revision are you using?

Please provide the output of `bt` in `coredumpctl gdb $pid` where `$pid` is the process id of the crashed program as listed by `coredumpctl`.

Ideally, please install debug symbols beforehand by adding the following to your configuration:

```nix
environment.enableDebugInfo = true;
environment.systemPackages = with pkgs; [
  gnome.mutter
  gnome.gnome-session
  glib
```

You should then re-log in to let environment variable changes from the debug-info module apply, or run the `coredumpctl gdb` command with `NIX_DEBUG_INFO_DIRS=/run/current-system/sw/lib/debug` environment variable.

Additionally, please post the contents of systemd journal at least a minute before the time the session crashed.
