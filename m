From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM + GNOME crashes after 20 seconds with autologin, systemd initrd, and plymouth enabled.
Date: Mon, 28 Jul 2025 03:08:02 +0000
Message-ID: <309190.c3125177862@nixpkgs.nixlore.dev>
In-Reply-To: <309190@nixpkgs.nixlore.dev>
References: <309190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309190#issuecomment-3125177862
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW a whole lot of debugging narrowed this down to: scripted initrd seems to hold an additional reference to VT 1, systemd initrd doesn’t, we don’t know exactly why, but it means that since GDM is on vt7 and will start its session on the earliest available VT, it starts on VT 1 with systemd initrd and VT 2 with scripted initrd; and then since we don’t have the correct `Conflicts=` for `getty@tty1.service`, the `getty` starts and clobbers the session.

That’s not exactly a root cause analysis since we don’t know exactly what the difference is between scripted and systemd initrd that makes VT 1 available in the latter but not the former, but we’re pretty confident that there’s no bug in systemd initrd here and that something about scripted initrd was just conveniently keeping a kernel reference count up and masking the bugs caused by our bad handling of display manager VTs. https://github.com/NixOS/nixpkgs/pull/428972 will fix that.
