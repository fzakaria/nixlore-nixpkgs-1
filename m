From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libbluray: fix withJava, withAACS, withBDplus
Date: Tue, 06 Jan 2026 08:56:10 +0000
Message-ID: <370686.c3713769455@nixpkgs.nixlore.dev>
In-Reply-To: <370686@nixpkgs.nixlore.dev>
References: <370686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370686#issuecomment-3713769455
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright! What it is actually missing is not stuff from `libbluray-awt-j2se`, but rather stuff from the Java standard library that's stripped from `jdk21_headless`. So `jdk21_headless` is fine at compile time, but it needs the full `jdk21` at runtime. Plus it still needs `LIBBLURAY_CP=${libbluray-full}/share/java/libbluray-j2se-${libbluray-full.version}.jar`. That's allowed menus to load on several test BR discs.
