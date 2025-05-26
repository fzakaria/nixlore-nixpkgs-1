From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Mon, 26 May 2025 17:46:00 +0000
Message-ID: <387308.c2910346522@nixpkgs.nixlore.dev>
In-Reply-To: <387308@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#issuecomment-2910346522
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the path being set like this in installPhase (no other package sets that specific variable). Might want to consider using patchelf:

```
        patchelf --set-interpreter ${glibc.out}/lib/ld-linux.so.2 \
                 --set-rpath ${lib.makeLibraryPath [ stdenv.cc.cc ]} \
                 --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]} \
                 "$out/bin/roc"
```
