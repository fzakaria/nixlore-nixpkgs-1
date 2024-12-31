From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing dialog in GNOME's Image Viewer crashes
Date: Tue, 31 Dec 2024 04:50:33 +0000
Message-ID: <369463.c2566130262@nixpkgs.nixlore.dev>
In-Reply-To: <369463@nixpkgs.nixlore.dev>
References: <369463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369463#issuecomment-2566130262
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. Looks like it is this upstream issue: https://gitlab.gnome.org/GNOME/xdg-desktop-portal-gnome/-/issues/150

Would you be able to provide a stack trace with debug symbols?

1. Enable the following NixOS options:

    ```nix
    services.nixseparatedebuginfod.enable = true;
    environment.systemPackages = [ pkgs.gdb ];
    ```

2. Set `DEBUGINFOD_URLS=http://127.0.0.1:1949` environment variable or re-log in for the module to set it in your session.

3. Reproduce the crash (to make sure it is the latest one).

4. Run `coredumpctl gdb` (optionally including a process id of the crash as listed by `coredumpctl` as the second argument, this will allow you to skip the third step).

5. In gdb get a backtrace with `bt`.
