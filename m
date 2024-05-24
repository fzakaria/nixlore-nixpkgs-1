From: "jshort" <jshort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug curl calls during a build
Date: Fri, 24 May 2024 20:22:46 +0000
Message-ID: <314364.c2130302611@nixpkgs.nixlore.dev>
In-Reply-To: <314364@nixpkgs.nixlore.dev>
References: <314364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314364#issuecomment-2130302611
X-GitHub-Login: jshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yuck:

```
https_proxy=myproxy:8080 /usr/bin/curl -4 https://sources.debian.org/data/main/s/sharutils/1:4.15.2-2+deb9u1/debian/patches/01-fix-heap-buffer-overflow-cve-2018-1000097.patch
curl: (5) Could not resolve proxy: myproxy
```
So it seems that `nix-build` is passing `-4` to force ipv4.  Is there a way to override this?
