From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Wed, 17 Jul 2024 21:00:30 +0000
Message-ID: <324693.c2234274527@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2234274527
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About these references to security issues and that xen is used as a critical part of a system i would prefer someone from Xen to review this merge request to add Reviewed-by in case we missed something.
I don't know if the Xen people are knowledgeable enough with Nix to review the "gnarly" parts of this PR. Still, it's important to note that the Xen developers assisted me through many choices in this update, including using efi-binutils for the entire build, selecting XSA patches, and enabling non-built-in iPXE.

I could ask on their Matrix or the Xen mailing lists if anyone would like to review this, but I'd rather not bother upstream with a downstream packaging of Xen unless absolutely necessary. Although old, the Xen Wiki has much of the information needed to package the hypervisor, and I feel most of the issues with these PRs lie in my limited knowledge of the Nix language.

Also, it should also be noted that Nixpkgs is in no position to be security-critical right now. After a lengthy discussion in the Security room, I was informed that there is simply no way to quickly patch software in Nixpkgs, as none of the work here can be secret, and all Hydra builds are public and updates must be uploaded to the channels automatically. Maybe when the governance issues end, and the Xen module is a bit more modernised, we can work with the Security team to get NixOS on the Xen pre-disclosure list and get security patches merged and pre-built in a special "secret" Hydra.

Anyways, do you feel that it is really necessary to ask for upstream input here?
