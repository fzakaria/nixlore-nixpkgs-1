From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Fri, 04 Oct 2024 16:54:03 +0000
Message-ID: <346392.c2394110602@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2394110602
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tani Regarding your suggestion to create a cut down version of the acl2 package that contains fewer books, as you pointed out in one of your followup comments, we actually already have `acl2-minimal` which merely builds ACL2 itself and none of the books. (And since it is unencumbered by the licensing problems found in the `books` directory, it's built by Hydra and cached on cache.nixos.org and everything.)

Unfortunately the standard build instructions for ACL2 from upstream generally make the assumption that you have the entire source directory checked out somewhere writable, e.g. in your home directory. Yes, they say that `basic` is an appropriate make target for someone wanting to get started, but the assumption is that if the user ever needs to use a book that isn't included in the `basic` target, then they can certify that particular book with `cert.pl`, or just run a broader `make` target in the `books` dir, and immediately start using it.

But in a distribution packaging context, this doesn't make as much sense. In particular, in NixOS, build artifacts are immutable. We do whatever we do during the build process, and then after that the entire source tree is frozen in `$out/share/acl2/`, so whatever books were not certified during the build are not possible to certify anymore afterwards. This is because ACL2 requires a certificate file to be in the same absolute directory (after resolving symlinks) as the book it is certifying, and that directory is now read-only.

Given that fact, I decided that it would be best if we just certified as many books as possible during the initial build, so that users won't encounter an uncertified book in the community books. The downsides of this are that it makes the build very slow, makes the output artifact very large, and increases the surface area of bugs which can break the build (such as this one where a new version of SBCL doesn't break the `make basic` target but it does break the `make all` target).

Ideally, I think, we would treat this similarly to other programming languages in nixpkgs, where there's a package for the central compiler or interpreter (ACL2 in this case) and then separate packages for each of its libraries. That will allow people to only build and install the libraries they are personally interested in, and bugs that crop up will be isolated to the package for the specific library triggering that bug.

There are some problems that need to be solved in order to adopt this approach, though.
1. As mentioned before, ACL2 cares at a deep level about the precise absolute path of a book and its certificate file. We may need to either patch ACL2 to or trick it somehow in order to accept a situation where it sees what looks like a source tree with books and certificates etc. but is actually a construct of symlinks pointing to files in various Nix store paths. There is a technical effort required here but also a philosophical question of whether such a modification would invalidate the correctness guarantees made by the ACL2 authors. Users may object to such patching of ACL2's correctness-ensuring mechanisms.
2. The community books that ship with the ACL2 source code are not really naturally separated into independent "libraries"; there is a lot of cross-importing (i.e. use of `(INCLUDE-BOOK)`) between them, because the developers assume that all users have all the books available (i.e. present on the system and either already certified or possible to certify in the future), because they are distributed with ACL2 itself. So we as the maintainers would have to make some decision about how to split up the books into separate packages and at what granularity.

Personally I do not have the bandwidth to tackle either of these two problems, which is why I've left the Nix expression as just building the entire community books, even though I know most users only use a small fraction of that. But if someone is willing to work on the modularization project I outlined above, I'd be happy to support its uptake into nixpkgs.

It may be worthwhile looking into what Debian does here; as I recall, they do split the community books into multiple modular packages, though they may not run into problem # 1 above because on Debian all packages install to the standard FHS directories rather than being isolated from each other like on NixOS.

Finally, I'll just add that I personally haven't been using ACL2 for the last 5 years or so, though I do try to build this package once in a while to make sure it's still working, upgrade it to the latest stable version, etc. So I may not be up to speed on the latest upstream developments.
