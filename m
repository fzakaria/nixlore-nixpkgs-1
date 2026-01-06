From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libbluray: fix withJava, withAACS, withBDplus
Date: Tue, 06 Jan 2026 08:41:52 +0000
Message-ID: <370686.c3713718241@nixpkgs.nixlore.dev>
In-Reply-To: <370686@nixpkgs.nixlore.dev>
References: <370686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370686#issuecomment-3713718241
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Annoyingly, libbluray 1.4.0 initially broke my menus, even though I had something like this set up.

I found that it actually seems to respect `JAVA_HOME` now, but I had to set `LIBBLURAY_CP=${libbluray-full}/share/java/libbluray-j2se-${libbluray-full.version}.jar`) in order to get them working again (debugged by watching my terminal when launching `vlc` under `export BD_DEBUG_MASK=0xFFFFF`). It looks for that `libbluray-j2se` in lots of places, but none of the places where it actually is.

Edit: That seems to be insufficient for another test I'm running... I guess sometimes it needs the classes from the `libbluray-awt-j2se` jar too, but I can't figure out the syntax it expects for multiple jars with `LIBBLURAY_CP` (if there is one)
