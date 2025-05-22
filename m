From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Thu, 22 May 2025 09:56:43 +0000
Message-ID: <409441.c2900616388@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2900616388
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try running the DE with `RUST_BACKTRACE=full`? It can be done like so:

```
{
  services.greetd.settings.default_session = {
    command = lib.mkForce ''${lib.getExe' pkgs.coreutils "env"} RUST_BACKTRACE=full XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe cfg.package}'';

    # **ONLY IF YOU HAVE AUTOLOGIN ENABLED AND CONFIGURED**
    initial_session = lib.mkForce ''${lib.getExe' pkgs.coreutils "env"} RUST_BACKTRACE=full XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe cfg.package}'';
  };
}
```

Reboot, login, start capturing logs with `journalctl -f` and reproduce the crash. That should give more insight. Thank you again.
