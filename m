From: "ReLoneR1" <ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: mouse capture issue in World of Warcraft
Date: Sat, 05 Oct 2024 18:56:01 +0000
Message-ID: <333806.c2395157537@nixpkgs.nixlore.dev>
In-Reply-To: <333806@nixpkgs.nixlore.dev>
References: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806#issuecomment-2395157537
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu 

I didnt got the answer for 2 weeks already from lutris forum or issues, but i dont really think anymore that its a lutris/wine problem. In order to summarize for you:

1) Bug occurs on native lutris, bottles, heroic. Bug does not exists in their flatpak versions.
2) Bug occurs on wineGE8-26 (lutris, bottles) and on protonGE9-15 (heroic). Their respective flatpak versions are using the same wine/proton.
3) Bug occurs on nvidia and on amd according to this comment [nixos discourse](https://discourse.nixos.org/t/solved-odd-mouse-capture-warping-issue-in-world-of-warcraft-on-nixos-specficially/41831/7)

So if native and flatpak both have their own same game-runtimes, but on native there is a mouse-look bug in wow. 
Does it mean that the problem is might be in packages that flatpak installs to replace system? For lutris - flatpak installs this:

net.lutris.Lutris
org.freedesktop.Platform.GL.default      (Mesa)
org.freedesktop.Platform.GL32.default
org.freedesktop.Platform.GL.nvidia-550-78
org.freedesktop.Platform.GL32.nvidia-550-78
org.freedesktop.Platform.ffmpeg-full
org.freedesktop.Platform.ffmpeg_full.i386
org.freedesktop.Platform.openh264
org.gnome.Platform
org.gnome.Platform.Compat.i386
org.winehq.Wine.DLLs.dxvk
org.winehq.Wine.gecko
org.winehq.Wine.mono

So the problem is probably not in wine or gnome or nvidia-driver. Maybe its in the mesa or ffmpeg-full or openh264? I dont have enough knowledge to debug root of this bug
