From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: vodozemac
Date: Fri, 23 May 2025 22:44:38 +0000
Message-ID: <410331.c2905963088@nixpkgs.nixlore.dev>
In-Reply-To: <410331@nixpkgs.nixlore.dev>
References: <410331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410331#issuecomment-2905963088
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, is it not a library of the same kind as olm on nixpkgs?

It is a library like `olm`. However, Rust packages in Nixpkgs do not need to have their dependencies packaged as well.

> If that's the case, is there anything stopping updates for Matrix clients which use olm to switch to vodozemac on nixpkgs?

Yes. Upstream needs to manually refactor their code so they start using `vodozemac` instead of `olm`. We've already updated the relevant clients that implemented `vodozemac`, but most haven't finished their work yet.

> Should I make a package update issue for whichever clients I can find that have updated to use vodozemac but of which derivations still use libolm?

Ideally you'd open PRs to update those yourself :)
But are you sure that any of the `olm`-dependent clients have updated? Aside from `cinny`, none of the clients listed [here](https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2289025802) have been updated.
