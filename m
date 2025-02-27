From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Thu, 27 Feb 2025 00:14:59 +0000
Message-ID: <384740.c2686492452@nixpkgs.nixlore.dev>
In-Reply-To: <384740@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#issuecomment-2686492452
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@9999years i have added the installation of icons and a desktop entry to the `package.nix`. i'd appreciate a lot if you could have a brief look at this.

i have tried installing this locally on my nixos machine (using flakes and home manager) via an overlay, but the desktop entry doesn't seem to get copied to the correct path (where is that anyway? i guess `~/.local/share/applications/roomarranger.desktop`?)

the mimetypes seem to have been deployed where they belong:
```
❯ cat ~/.local/share/applications/mimeapps.list
[Added Associations]
application/com.roomarranger.project=roomarranger.desktop;
application/com.roomarranger.object=roomarranger.desktop;
```
same for the icons:
```
❯ find ~/.local/share/icons/hicolor -name "roomarranger-icon.png"

/home/n2o/.local/share/icons/hicolor/256x256/apps/roomarranger-icon.png
/home/n2o/.local/share/icons/hicolor/64x64/apps/roomarranger-icon.png
[...]
```
but the desktop entry is missing:
```
❯ ls -l ~/.local/share/applications/roomarranger.desktop
"/home/n2o/.local/share/applications/roomarranger.desktop": No such file or directory (os error 2)
```
it seems to be in the right place in the `result` folder though:
```
nixpkgs on  master
❯ l result/share/applications/
Permissions Size User Date Modified Name
.r--r--r--   278 root  1 Jan  1970   roomarranger.desktop
```
any idea what i've done wrong? any feedback from anyone is much appreciated! <3
