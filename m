From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: a52dec
Date: Mon, 18 Mar 2024 11:44:39 +0000
Message-ID: <296886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296886
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

try to build a52dec from source with substitutes off

### Additional context
I've had this override in place for a few weeks now and I don't think I have the original failed build log any more but I don't think anything has changed.
Working mirror:
```nix
                                           a52dec = prev.a52dec.overrideAttrs (attrs: rec {
                                             version = "0.7.4";
                                             src = prev.fetchurl {
                                               url = "https://ftp2.osuosl.org/pub/blfs/conglomeration/a52dec/a52dec-${version}.tar.gz";
                                               sha256 = "oh1ySrOzkzMwGUNTaH34LEdbXfuZdRPu9MJd5shl7DM=";
                                             };
                                           });
```
This taking it from some BLFS mirror because that's the first reasonable source I found it at.
I think the files are gone from sourceforge or some api change at sourceforge is preventing download for the src defined in nixpkgs.

### Notify maintainers
@wegank 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296886
