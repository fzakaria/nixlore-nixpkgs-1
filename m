From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: missing lib
Date: Mon, 16 Dec 2024 16:46:37 +0000
Message-ID: <365587.c2546130607@nixpkgs.nixlore.dev>
In-Reply-To: <365587@nixpkgs.nixlore.dev>
References: <365587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365587#issuecomment-2546130607
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Debian does not explicitly enable pam: https://salsa.debian.org/vmware-packaging-team/pkg-open-vm-tools/-/blob/master/debian/rules?ref_type=heads#L16.
> 
> When I run the `configurePhase` I see that pam is picked up: `checking for pam_start in -lpam... yes`

Yes have see on my side too this : 

```
checking for security/pam_appl.h... yes
checking for pam_start in -lpam... yes
```

On Gentoo interesting point : 

```
if use pam; then
		rm "${ED}"/etc/pam.d/vmtoolsd || die
		pamd_mimic_system vmtoolsd auth account
	fi
```
