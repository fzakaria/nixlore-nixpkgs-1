From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cnijfilter_2_80 : filter crash
Date: Sat, 23 Dec 2023 10:09:51 +0000
Message-ID: <276125.c1868260101@nixpkgs.nixlore.dev>
In-Reply-To: <276125@nixpkgs.nixlore.dev>
References: <276125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276125#issuecomment-1868260101
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, the glibc in 23.11 has more hardening checks to detect buggy code, and this crash looks like the code in the filter is tripping one of those checks.
Can you try replacing `pkgs.cnijfilter_2_80` by
```
(pkgs.cnijfilter_2_80.overrideAttrs(old: {
hardeningDisable = [ "fortify" ];
}))
```
and retry ?
