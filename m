From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2022-10-18 -> unstable-2023-11-28
Date: Fri, 29 Dec 2023 00:36:01 +0000
Message-ID: <277128.c1871645840@nixpkgs.nixlore.dev>
In-Reply-To: <277128@nixpkgs.nixlore.dev>
References: <277128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277128#issuecomment-1871645840
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why that was no longer working, I added `python3Packages.boost` to `python-mapnik`'s `propagatedBuildInputs` as that being missing seemed to be causing the library (`libboost_python310.so`) to be missing, I.E.:
```
/nix/store/...-binutils-2.40/bin/ld: cannot find -lboost_python310: No such file or directory
```
