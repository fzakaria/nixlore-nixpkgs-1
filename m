From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 23:10:18 +0000
Message-ID: <348193.rc1798616607@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798429427@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798429427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798616607
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +          packages = [ cfg.package ];
> +
> +          # Recommended by upstream
> +          # https://github.com/YaLTeR/niri/wiki/Important-Software#authentication-agent
> +          user.services.niri-polkit-agent = lib.mkIf config.security.polkit.enable {
> +            description = "Niri PolicyKit Authentication Agent";
> +            partOf = [ "graphical-session.target" ];
> +            wantedBy = [ "niri.service" ];

I'm assuming this is another issue from older versions of niri-flake's service. The example given in the issue isn't reproducible with this configuration
```console
$ systemctl --user cat niri-polkit-agent.service
# /etc/systemd/user/niri-polkit-agent.service
[Unit]
Description=Niri PolicyKit Authentication Agent
PartOf=graphical-session.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/vdrlsfgcq1wfzi4kzsc1n2zd5m435pyv-glibc-locales-2.39-52/lib/locale/locale-archive"
Environment="PATH=/nix/store/0kg70swgpg45ipcz3pr2siidq9fn6d77-coreutils-9.5/bin:/nix/store/fnq94lw19pnwdl9p8zhfrad4jmlgxlbr-findutils-4.10.0/bin:/nix/store/vsyc8jhsr4d9lm2r8yqq9n3j4i66inlj-gnugrep-3.11/bin:>
Environment="TZDIR=/nix/store/897xqnq52vw76991r5m80h9j91370vj9-tzdata-2024a/share/zoneinfo"
BusName=org.kde.polkit-kde-authentication-agent-1
ExecStart=/nix/store/iwl4n75c161a9xx1nj56wy90hqf8wq4y-polkit-kde-agent-1-5.27.11/libexec/polkit-kde-authentication-agent-1
Restart=on-failure
Slice=background.slice
TimeoutSec=5sec
Type=simple

[Install]
WantedBy=niri.service

$ flatpak run --command=sh org.gnome.Platform//47
[📦 org.gnome.Platform ~]$ xdg-open https://nixos.org
[📦 org.gnome.Platform ~]
```
