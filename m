From: "umbra" <umbra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Thu, 22 May 2025 17:32:17 +0000
Message-ID: <386060.c2902038134@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2902038134
X-GitHub-Login: umbra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  I suspect you are using 24.11 (if not, ignore this).

  The work documented in this thread has been taking place in unstable,
which should roll into stable next week (approximately).  After you upgrade
to 25.05, try re-enabling apparmor.

  If you require apparmor, and the above does not fix the problem, consider
switching to lxd until it is fixed.  "Should" (TM) be as simple as changing
"virtualisation.incus" to "virtualisation.lxd" in your config.

On Wed, May 21, 2025 at 10:32 PM Phil Michel ***@***.***>
wrote:

> *philmichel* left a comment (NixOS/nixpkgs#386060)
> <https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2899725960>
>
> I had to add (very suboptimal, I know):
>
> security.apparmor.policies."incusd".state = lib.mkForce "disable";
>
> to my config. Hoping someone else understands AppArmor well enough to
> implement a proper upstream fix.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2899725960>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA5NTV5WZMSPDJ5V3DRHMD27UZKVAVCNFSM6AAAAABYD67PP2VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDQOJZG4ZDKOJWGA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
