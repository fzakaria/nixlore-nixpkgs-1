From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Fri, 04 Oct 2024 22:45:51 +0000
Message-ID: <346043.c2394760414@nixpkgs.nixlore.dev>
In-Reply-To: <346043@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#issuecomment-2394760414
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Xcode project files are baroque and unreadable. Keeping them in sync with our Meson build system rewrites may be painful. I have been convinced that rewriting the build systems into Meson is the right approach here, but I still worry about bitrot and drift. This is not really an avoidable problem, but it ties in to the subsequent points.

That’s the point of the Xcode project hash (as requested in the review of https://github.com/NixOS/nixpkgs/pull/307880). One can’t just ignore Xcode project file changes. Well, one can, but that would be due to maintainer malpractice instead of bitrot.

> It seems like it might be a good idea to merge the source release updates into the commits that rewrite them, as in some parts you have ported build system logic to Meson only to rearrange and rewrite it before anyone has even had a chance to use it.

I split the build system changes out as part of structuring the commit history and to try to keep things evaluating as the changes are implemented. I’m not dead set against it, but I’d prefer not having the version updates squashed into the updates making the build system changes.

> I think we should focus on packaging things that are useful for Nixpkgs builds; even unixtools aliases that are not used anywhere else in the tree I am somewhat sceptical of.

The following packages are new: doc_cmds, IOKitTools, libpcap, libsbuf, libxo, mail_cmds, misc_cmds, patch_cmds, and remote_cmds. copyfile and removefile are built from source for the first time. Of those, the cmds were added just because I could and because they were easy. The rest are needed.

* IOKitTools is needed by https://github.com/NixOS/nixpkgs/pull/343156;
* libpcap was requested on Matrix for a package that needs Apple’s extensions to libpcap;
* libsbuf is required by some of the source releases;
* libxo is required by some of the source releases; and
* copyfile and removefile are needed by some of the source releases due to using APIs not available in even the 11.3 SDK.

If the cmds are really an issue, they can be dropped provided there is an equivalent packaged in nixpkgs and working on Darwin. Otherwise, I don’t think we should be depending on impure system commands when possible.

The plan for 25.05 is to look at making darwin.ICU and darwin.libpcap be the default implementations on Darwin, so that we are not just maintaining them for one or two packages. ICU is updated regularly. libpcap is based on libpcap 1.10.1. Perhaps the extensions could be factored out into patches applied to the main derivation in nixpkgs. That’s all post-24.11 work.
