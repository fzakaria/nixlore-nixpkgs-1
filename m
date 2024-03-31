From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Sun, 31 Mar 2024 00:01:23 +0000
Message-ID: <300055.c2028501316@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2028501316
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done any thorough testing, but it appears to me based on my and others' reading of https://www.openwall.com/lists/oss-security/2024/03/29/4/1, that although the trojaned code is *shipped* in NixOS unstable, it is not linked in at build time and will never show up in your /nix/store. This is because of the line

```
if test -f "$srcdir/debian/rules" || test "x$RPM_ARCH" = "xx86_64";then
```

which checks for the existence of `debian/rules`, indicating that xz is being packaged into an apt-based distribution (and for an x86_64 system). If this test fails, the trojan doesn't get inserted.
