From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpackPhase: fail when tar extract would overwrite files
Date: Sat, 14 Sep 2024 00:18:10 +0000
Message-ID: <341678.c2350733147@nixpkgs.nixlore.dev>
In-Reply-To: <341678@nixpkgs.nixlore.dev>
References: <341678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341678#issuecomment-2350733147
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 @fpletz

this change breaks `tzdata` as it unpacks two tarballs with the same filenames over eachother.

Do you have input on how to rectify?

tzdata build
```
tzdata> Running phase: unpackPhase
tzdata> unpacking source archive /nix/store/39z4s69v0rs5q41x1bpwy8qpark4bd7i-tzdata2024a.tar.gz
tzdata> unpacking source archive /nix/store/yl79i12bnsg5qb38v4fbmpg8mk3k2yd3-tzcode2024a.tar.gz
tzdata> tar: calendars: Cannot open: File exists
tzdata> tar: CONTRIBUTING: Cannot open: File exists
tzdata> tar: LICENSE: Cannot open: File exists
tzdata> tar: Makefile: Cannot open: File exists
tzdata> tar: NEWS: Cannot open: File exists
tzdata> tar: README: Cannot open: File exists
tzdata> tar: SECURITY: Cannot open: File exists
tzdata> tar: theory.html: Cannot open: File exists
tzdata> tar: version: Cannot open: File exists
tzdata> tar: Exiting with failure status due to previous errors
tzdata> do not know how to unpack source archive /nix/store/yl79i12bnsg5qb38v4fbmpg8mk3k2yd3-tzcode2024a.tar.gz
error: builder for '/nix/store/f9dllqivwbnz79fxxh9wrqjbzs2yjzmk-tzdata-2024a.drv' failed with exit code 1;
       last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/39z4s69v0rs5q41x1bpwy8qpark4bd7i-tzdata2024a.tar.gz
       > unpacking source archive /nix/store/yl79i12bnsg5qb38v4fbmpg8mk3k2yd3-tzcode2024a.tar.gz
       > tar: calendars: Cannot open: File exists
       > tar: CONTRIBUTING: Cannot open: File exists
       > tar: LICENSE: Cannot open: File exists
       > tar: Makefile: Cannot open: File exists
       > tar: NEWS: Cannot open: File exists
       > tar: README: Cannot open: File exists
       > tar: SECURITY: Cannot open: File exists
       > tar: theory.html: Cannot open: File exists
       > tar: version: Cannot open: File exists
       > tar: Exiting with failure status due to previous errors
       > do not know how to unpack source archive /nix/store/yl79i12bnsg5qb38v4fbmpg8mk3k2yd3-tzcode2024a.tar.gz
       For full logs, run 'nix log /nix/store/f9dllqivwbnz79fxxh9wrqjbzs2yjzmk-tzdata-2024a.drv'.
```
