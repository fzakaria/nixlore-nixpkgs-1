From: "techhazard" <techhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin-web: how to customize config.json?
Date: Mon, 05 Feb 2024 15:03:11 +0000
Message-ID: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I would like to change the `config.json` file to customize my jellyfin login page (to add an extra button/link)
According to the [jellyfin documentation](https://jellyfin.org/docs/general/clients/web-config/), that should be in the root of the "web root" directory.

It turns out that this "web root" directory is inside the `/nix/store` (thus readonly), and part of the `jellyfin-web` package.

How can I overwrite/customize this file?

### Steps To Reproduce
#### 1. Install jellyfin on nixos:
```nix
#configuration.nix
{ ... }: {
   services.jellyfin.enable = true;
}
```
#### 2. Take a look at the `ExecStart` script for `jellyfin.service`:
```sh
systemctl cat jellyfin.service | awk -F= '$1=="ExecStart" {print $2}' | awk '{print $1}' | xargs cat
```
Which in my case ends with the line
```sh
# ...
exec "/nix/store/wdilbmr53p3gnwhnajfsmbazbcla62ga-jellyfin-10.8.13/lib/jellyfin/jellyfin"  --ffmpeg /nix/store/wyfhqh26kssp6735460gm7psk4y5d7nr-jellyfin-ffmpeg-6.0-7-bin/bin/ffmpeg --webdir /nix/store/m2844vmwhz5xykxi66fagcd8nw86j95k-jellyfin-web-10.8.13/share/jellyfin-web "$@"
```
Which tells me that the webroot is in the nix store: `/nix/store/m2844vmwhz5xykxi66fagcd8nw86j95k-jellyfin-web-10.8.13/share/jellyfin-web`

Then I can view the used `config.json` easily:
```sh
$ cat /nix/store/m2844vmwhz5xykxi66fagcd8nw86j95k-jellyfin-web-10.8.13/share/jellyfin-web/config.json
{
  "includeCorsCredentials": false,
  "multiserver": false,
  "themes": [
    {
      "name": "Apple TV",
      "id": "appletv",
      "color": "#bcbcbc"
    }, {
      "name": "Blue Radiance",
      "id": "blueradiance",
      "color": "#011432"
    }, {
      "name": "Dark",
      "id": "dark",
      "color": "#202020",
      "default": true
    }, {
      "name": "Light",
      "id": "light",
      "color": "#303030"
    }, {
      "name": "Purple Haze",
      "id": "purplehaze",
      "color": "#000420"
    }, {
      "name": "WMC",
      "id": "wmc",
      "color": "#0c2450"
    }
  ],
  "menuLinks": [],
  "servers": [],
  "plugins": [
    "playAccessValidation/plugin",
    "experimentalWarnings/plugin",
    "htmlAudioPlayer/plugin",
    "htmlVideoPlayer/plugin",
    "photoPlayer/plugin",
    "comicsPlayer/plugin",
    "bookPlayer/plugin",
    "youtubePlayer/plugin",
    "backdropScreensaver/plugin",
    "pdfPlayer/plugin",
    "logoScreensaver/plugin",
    "sessionPlayer/plugin",
    "chromecastPlayer/plugin"
  ]
}
```

### Expected behavior
There is a clear way (in something like `service.nixos.webConfig`??) to customize this file.

### Notify maintainers
@nyanloutre @minijackson @purcell @jojosch

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286503
