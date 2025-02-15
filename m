From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: don't check for broken symlinks
Date: Sat, 15 Feb 2025 15:15:27 +0000
Message-ID: <380551.c2660966798@nixpkgs.nixlore.dev>
In-Reply-To: <380551@nixpkgs.nixlore.dev>
References: <380551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380551#issuecomment-2660966798
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isabelle's own source is needed, however these are the sources of the prebuilt external theorem provers. So I would instead to this:
```diff
     for comp in contrib/jdk* contrib/polyml-* contrib/verit-* contrib/vampire-* contrib/e-*; do
       rm -rf $comp/${if stdenv.hostPlatform.isx86 then "x86" else "arm"}*
     done
+    rm -rf contrib/*/src
```
