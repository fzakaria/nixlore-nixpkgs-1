From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamemode: D-Bus error
Date: Sun, 21 Jul 2024 02:31:23 +0000
Message-ID: <321951.c2241392197@nixpkgs.nixlore.dev>
In-Reply-To: <321951@nixpkgs.nixlore.dev>
References: <321951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321951#issuecomment-2241392197
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `gamemoded.service` running?
> 
> ```
> systemctl status --user gamemoded.service
> ```

It is not, in fact it doesn't exist at all. Weird!

```
┌───────────────────>
│keenan in ~
❄️ zsh ›
└─>stat /home/keenan/.config/systemd/user/gamemoded.service
  File: /home/keenan/.config/systemd/user/gamemoded.service -> /nix/store/1swkkkxrzdprhx49lflbwmsq3m13i056-gamemode-1.8.1/share/systemd/user/gamemoded.service
  Size: 95              Blocks: 8          IO Block: 4096   symbolic link
Device: 0,56    Inode: 27553060    Links: 1
Access: (0777/lrwxrwxrwx)  Uid: ( 1000/  keenan)   Gid: (  100/   users)
Access: 2024-07-20 08:18:02.515303277 -0500
Modify: 2024-05-31 10:19:31.467153888 -0500
Change: 2024-05-31 10:19:31.467153888 -0500
 Birth: 2024-05-31 10:19:31.467153888 -0500

┌───────────────────>
│keenan in ~
❄️ zsh ›
└─>cat /nix/store/1swkkkxrzdprhx49lflbwmsq3m13i056-gamemode-1.8.1/share/systemd/user/gamemoded.service
cat: /nix/store/1swkkkxrzdprhx49lflbwmsq3m13i056-gamemode-1.8.1/share/systemd/user/gamemoded.service: No such file or directory
```

I do see the service here:
```
┌───────────────────>
│keenan in ~
❄️ zsh ›
└─>cat /nix/store/4pzdvjjlh9ly35lqm2jfj59qdmyv4vq1-unit-gamemoded.service/gamemoded.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/zshzrwn4zc9132jyz9xp11jr9agb4aqk-glibc-locales-2.39-52/lib/locale/locale-archive"
Environment="PATH=/nix/store/vzyp37b7sx71a65940dja16scb4s1l6v-pkexec"
Environment="TZDIR=/nix/store/k6vxnriwl3ywpmlmvif3zr418j7dwm1n-tzdata-2024a/share/zoneinfo"
ExecStart=
ExecStart=/run/wrappers/bin/gamemoded

[Install]
WantedBy=default.target
```

Manually symlinking makes it work just fine, so I'm thinking there's something with the activation and maybe home-manager interfering.

I must've ran an `systemctl enable --user gamemoded.service` at some point, which would explain the issue. I'm going to close the issue as it is operator error. Thanks for the assistance!
