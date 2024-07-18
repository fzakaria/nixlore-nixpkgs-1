From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Thu, 18 Jul 2024 18:27:49 +0000
Message-ID: <324693.c2237235020@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2237235020
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the PR itself, Xen is not really in knowledge area so I'm not going to be really useful. However:
> 
> It would be nice if in the fetchpatch used in xsaPatch to set the name argument to something including the CVE ID. It helps vulnerability scanners, SBOM tool generators and similar to check if a publicly known vulnerability has been patched or not.
The `name` attribute is already used in the URL that contains the patch, and not all Xen Security Advisories have CVEs assigned to them. Also, one XSA may contain multiple patches. See https://xenbits.xen.org/xsa/advisory-206.html, which contains numerous different .patch files, and no CVE assigned to any of them. On the other hand, there is https://xenbits.xen.org/xsa/advisory-218.html, which contains 3-4 patches per release, but only two assigned CVEs.
The ideal solution here would be if these vulnerabilities scanners were patched to identify XSA numbers as well. Failing that, how could the CVE information be exposed for XSAs that do include them?
> This upgrade should probably be mentioned in the 24.11 release notes.
#324911 updates the NixOS module, and adds a release note.
> Getting feedback from upstream when/if needed does not hurt if they are willing to do it.
My question is if upstream feedback is even needed here. I don't see how they can help at this point in time, and they have already assisted me with many parts of this PR that would have required their attention.
