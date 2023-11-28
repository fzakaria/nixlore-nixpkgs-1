From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdcron: fix build by correcting a C function conflict in nokogiri
Date: Tue, 28 Nov 2023 20:58:38 +0000
Message-ID: <270725.c1830735223@nixpkgs.nixlore.dev>
In-Reply-To: <270725@nixpkgs.nixlore.dev>
References: <270725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270725#issuecomment-1830735223
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I figured out how I can achieve this by following the steps [here](https://releases.nixos.org/nix/nix-0.16/build/565033/download/1/manual/index.html#id494024), but in my test, `patch` happily applies the file. I'm not sure what the difference during the Nix build is, so I'm even more stumped now.
```
[user@nixos:/tmp/build/source]$ patch -p1 < /home/[...]/nixpkgs/pkgs/tools/audio/mpdcron/fix-canonicalize-conflict-with-glibc.patch
patching file ext/nokogiri/xml_document.c
```
