From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cernlib: 2006 -> 2024.06.12.0
Date: Mon, 02 Sep 2024 06:21:42 +0000
Message-ID: <336597.c2323904805@nixpkgs.nixlore.dev>
In-Reply-To: <336597@nixpkgs.nixlore.dev>
References: <336597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336597#issuecomment-2323904805
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on Darwin applying this patch: [geant321-fix-weak-alias-on-darwin.patch](https://github.com/user-attachments/files/16832928/geant321-fix-weak-alias-on-darwin.patch)

But then:

``` console
$ realpath ./result
/nix/store/37idfl6144dsrlvg27fhdi67cj1dp35m-cernlib-2024.06.12.0
$ ./result/bin/cernlib
Can't find CERNLIB libraries in /nix/store/37idfl6144dsrlvg27fhdi67cj1dp35m-cernlib-2024.06.12.0/lib/cernlib/2024!
$ ./result/bin/cernlib-static
/nix/store/37idfl6144dsrlvg27fhdi67cj1dp35m-cernlib-2024.06.12.0/lib/cernlib/2024/lib/libpacklib.a
```

This output is pointing to non-existing path (And no shared libs?)
