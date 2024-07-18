From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Thu, 18 Jul 2024 17:46:58 +0000
Message-ID: <324693.c2237157966@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2237157966
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] 
> for instructions how to manage the security of this package

I'm not sure if there is something really specific to it requiring to manage in a different way than usual.

Given the inherent complexity of something like xen it would however be wise if a team of people would take care of its maintenance in nixpkgs in a collaborative way. Having a single maintainer will likely lead to same result than today: something unmaintained, not secure and broken.

The discussion about getting getting information/patches before the public disclosure of an advisory is wider than "only" Xen and I'm not sure to see the point being made with this sentence:

> Also, it should also be noted that Nixpkgs is in no position to be security-critical right now. After a lengthy discussion in the Security room, I was informed that there is simply no way to quickly patch software in Nixpkgs [...]

This may or may not be true depending on how you handle your systems and your specific threat model.

In the specific case of Xen being on their disclosure ML is unlikely to yield a significant advantage: the number of rebuilds involved in a Xen upgrade is not that big so it does not need to go through `staging`. The timing between the moment the PR is merged and the content is available in the binary caches should be quite reasonable. It also means it is also possible for an individual to apply the patch directly without needing a large amount of compute power to rebuild it.

Outside of the specific case of Xen:
* no, NixOS does not have a representative on the linux-distros ML. Note that the representives are listed on this page https://oss-security.openwall.org/wiki/mailing-lists/distros (and membership requests are posted on the OSS Security ML)
* yes, it is possible that sometimes individuals in the community get a heads up before the disclosure of embargoed information (because of their work, personal contacts...)


--------------


On the PR itself, Xen is not really in knowledge area so I'm not going to be really useful. However:
* It would be nice if in the `fetchpatch` used in `xsaPatch` to set the `name` argument to something including the CVE ID. It helps vulnerability scanners, SBOM tool generators and similar to check if a publicly known vulnerability has been patched or not.
* This upgrade should probably be mentioned in the 24.11 release notes.
* Getting feedback from upstream when/if needed does not hurt if they are willing to do it.
