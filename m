From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmol: 16.2.21 -> 16.3.1
Date: Tue, 22 Oct 2024 16:41:22 +0000
Message-ID: <349514.r2385762142@nixpkgs.nixlore.dev>
In-Reply-To: <349514@nixpkgs.nixlore.dev>
References: <349514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349514#pullrequestreview-2385762142
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A bunch of errors such as `Jmol failed to create file /build/tmp5471b50a/dir_0blgty3a/preview.png: vwr handling error condition: java.lang.IllegalAccessError: class org.jmol.awt.Image (in unnamed module @0x6ce2b319) cannot access class sun.awt.image.ToolkitImage (in module java.desktop) because module java.desktop does not export sun.awt.image to unnamed module @0x6ce2b319` while running Sage tests. That's because I mistakenly unpinned the jdk version sometime last year. According to [upstream](https://sourceforge.net/p/jmol/mailman/message/58818762/), JDK 8 is preferred.
