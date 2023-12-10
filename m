From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Sun, 10 Dec 2023 16:35:43 +0000
Message-ID: <273280.c1849014446@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1849014446
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems only scanners covered by SANE's `plustek` driver are affected by this, as only those use locks as per `grep`:

```
% grep -R /var/lock /nix/store/4wxksva2132pc1ddy4rk83mx2j8q9p82-sane-backends-1.2.1
grep: /nix/store/4wxksva2132pc1ddy4rk83mx2j8q9p82-sane-backends-1.2.1/lib/sane/libsane-plustek.so.1.2.1: binary file matches
grep: /nix/store/4wxksva2132pc1ddy4rk83mx2j8q9p82-sane-backends-1.2.1/lib/sane/libsane-plustek.so.1: binary file matches
grep: /nix/store/4wxksva2132pc1ddy4rk83mx2j8q9p82-sane-backends-1.2.1/lib/sane/libsane-plustek.so: binary file matches
```

http://www.sane-project.org/lists/sane-backends-cvs.html#S-PLUSTEK

Note this driver, even though called `plustek`, handles also many other vendors' scanners, including some Canon, Epson, HP, and others.
