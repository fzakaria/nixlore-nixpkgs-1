From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2.12 Hash mismatch in fixed output derivation '/nix/store/bymdgh24nqpbi25rqnl30krcmj2kkxfb-23_CVE-2024-49504.patch.drv
Date: Tue, 28 Oct 2025 16:35:56 +0000
Message-ID: <413965.c3457423580@nixpkgs.nixlore.dev>
In-Reply-To: <413965@nixpkgs.nixlore.dev>
References: <413965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413965#issuecomment-3457423580
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not actually fixed: https://cgit.git.savannah.gnu.org/cgit/grub.git/patch/?id=13febd78db3cd85dcba67d8ad03ad4d42815f11e is still listed in nixpkgs as `sha256-U7lNUb4iVAyQ1yEg5ECHCQGE51tKvY13T9Ji09Q1W9Y=` while it's actually `sha256-GejDL9IKbmbSUmp8F1NuvBcFAp2/W04jxmOatI5dKn8=`

This is usually obscured by the fact that the nix cache has the 'old' version of this patch.

I've reviewed the differences. I don't think there's anything malicious going on, but it seems savannah has changed the number of context lines it includes for the second hunk of grub-core/normal/auth.c .

I'll PR an updated hash.
