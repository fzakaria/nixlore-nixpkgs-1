From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Fri, 04 Oct 2024 16:32:17 +0000
Message-ID: <346392.c2394070787@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2394070787
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacscred As a maintainer of this package, as far as I am concerned, this is a perfectly valid ticket to open. I think you don't understand what "book certification" means in the context of ACL2.

@tani Thanks for your report. I was able to replicate the build failure on my NixOS machine, although the build worked fine for me as late as a couple of months ago (on SBCL 2.3.0). As you later pointed out, this is a bug related to recent versions of SBCL. Because the `acl2` package is marked as "unfree" (because of problematic licensing of some of the community books), cache.nixos.org doesn't build it, otherwise this would have been noticed by the person who upgraded SBCL. I think our options for directly fixing the bug are
1. backporting the fix from ACL2 upstream as a patch; or, 
2. if master there has moved too far since the 8.5 release (which it may well have), abandoning stable version 8.5 and upgrading the `acl2` in nixpkgs to a snapshot version from current master
3. reintroducing an older version of SBCL in nixpkgs (separately from the existing up-to-date SBCL of course) to build ACL2 from

BTW I think you meant to ping @7c6f434c rather than @raskin as the second maintainer here. (I see that he has already found the ticket though :slightly_smiling_face:) The `default.nix` file lists `[ kini raskin ]` as the maintainers of the package, but that's not a list of github usernames, it's a list of attributes in `maintainers/maintainer-list.nix` where you can look up the maintainers' email addresses and github usernames.
