From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Sat, 27 Jan 2024 10:50:24 +0000
Message-ID: <270727.c1913113167@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1913113167
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building my system with mutable etc fails with `mkcomposefs: Can't add child: File exists`
I think this is because the generated dump contains duplicates (after path normalization) like
```
//X11 4096 40755 1 0 0 0 1.0 - - -
//X11/xorg.conf.d 4096 40755 1 0 0 0 1.0 - - -
//X11/xorg.conf.d/10-evdev.conf 100 120777 1 0 0 0 1.0 /<<NIX>>/xf86-input-evdev-2.10.6/share/X11/xorg.conf.d/10-evdev.conf - -
//tailord 100 120777 1 0 0 0 1.0 /var/lib/tailord/ - -
/X11 4096 40755 1 0 0 0 1.0 - - -
/X11/xorg.conf.d 4096 40755 1 0 0 0 1.0 - - -
/X11/xorg.conf.d/00-keyboard.conf 100 120777 1 0 0 0 1.0 /<<NIX>>/etc-X11-xorg.conf.d-00-keyboard.conf - -
/X11/xorg.conf.d/40-libinput.conf 100 120777 1 0 0 0 1.0 /<<NIX>>/xf86-input-libinput-1.4.0/share/X11/xorg.conf.d/40-libinput.conf - -
```
and mkcomposefs then trips over them trying to add nodes twice
