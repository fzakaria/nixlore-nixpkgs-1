From: "meebey" <meebey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Sun, 31 Mar 2024 01:10:52 +0000
Message-ID: <300055.c2028517488@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2028517488
X-GitHub-Login: meebey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since nobody seems to have mentioned it yet; is there a reason why the current xz package for unstable is not simply downgraded to a for now known good version (< 5.6.x) as done by other distros?  nixpks/master@https://github.com/NixOS/nixpkgs/commit/c53bbe30cd195e452c124473bee0cea050bea546 (current HEAD) points to xz 5.6.1.  Even if the malicious payload is not shipped in Nix's build output (as pointed out because of failing "if test -f debian/rules" check) the 5.6.x source code releases are known to be trojanized and not all mechanisms of the payload delivery may not have been identified yet. Thus downgrading from a known tainted version (even if deemed non-affected) provides additional safety in case assumptions get broken.

I suspect the decision of GitHub shutting down the xz repo may be related to this aspect, but I just want to double check the "no mitigation" actions yet situation.
