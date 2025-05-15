From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pdftk: use minimal jre"
Date: Thu, 15 May 2025 18:51:52 +0000
Message-ID: <407366.c2884776741@nixpkgs.nixlore.dev>
In-Reply-To: <407366@nixpkgs.nixlore.dev>
References: <407366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407366#issuecomment-2884776741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make sure that bcprov and commons-lang3 are installed and included in the classpath. See also [gitlab.com/pdftk-java/pdftk/issues/2](https://gitlab.com/pdftk-java/pdftk/issues/2).

That issue is something different and not related to this.

> I'd say that how this problem looks like implies that a proper fix will need some discussion of coverage not to break some other functionality (and the impact of revert is closure size only).

You cannot break other functionality by including more bits of the jdk. The Java 9 Module system just cuts down unnecessary bits of the jdk by basically not copying them in the minimal jre.

We are talking here about a closure size increase of almost 900 MB. 😅
