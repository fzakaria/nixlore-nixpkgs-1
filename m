From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Wed, 10 Jul 2024 15:15:30 +0000
Message-ID: <318599.c2220781189@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2220781189
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinions on how this should be done, as an industrial user (meaning running servers that people depend on):

* The writeup https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2211515713 by @pacien is a great and exactly what's needed to make good decisions.
* The `security` tag is correct here. This was a big Local Privilege Escalation bug.
* This should _not_ be backported to stable if it requires manual user interaction:
  * Lots of people run stable with [`system.autoUpgrade`](https://search.nixos.org/options?channel=24.05&show=system.autoUpgrade.enable&from=0&size=50&sort=relevance&type=packages&query=autoUpgrade) to get 0-manual-involvement security updates (great value!). They rely on servers staying online, and getting automatic fixes for critical security bugs, such as the recent [OpenSSH Remote Code Execution vulnerability](https://discourse.nixos.org/t/security-advisory-openssh-cve-2024-6387-regresshion-update-your-servers-asap/48220/21).
  * Thus **stable changes should never break `autoUpgrade`**.
    Introducing e.g. a `throw` error during evaluation (e.g. telling the user that they should change their NixOS options) would stop automatic updates, preventing systems from automatically getting much more important fixes, like the OpenSSH fix.
  * Making a change stable that just turns the services in question _off_ would be wrong. Lots of servers are set up such that Local Privilege Escalation does not matter / is a very small threat. The services staying online is important. Stable should backport straightforward fixes; when re-archtitecturing is needed to fix wrong security architecture (as happens here), that should be in `unstable` and be part of the next release.
* What this PR does (multiple independent fcgiwrap instances) is the correct technical solution.
* This PR is acceptable for `nixos-unstable`.

But I think it would have been even better to:

* Do the fix as `services.fcgiwraps`, keep `services.fcgiwrap` unchanged.
  (As suggested by @bendlas.)
  * This allows trivial backporting of this change to stable without breakage.
  * Also reduces damage and allows users to switch back if we find that the fix is not quite correct.
  * Lets stable users choose whether fixing a Local Privilege Escalation is something they need to fix now or with the next release.
* Immediately wrap an eval warning around `services.fcgiwrap`, land that in unstable and stable.
  This will make all users that interactively upgrade NixOS notice and upgrade fast, while not breaking `autoUpgrade`.
* Make a security announcement (as proposed above, [here](https://discourse.nixos.org/c/announcements/security/56)).
* On unstable, add a warning that `services.fcgiwrap` is insecure and unmaintained, and will be removed soon.
  Remove the old module shortly before the release of NixOS 24.11, or remove it for NixOS 25.05 (removing it later would allow users to upgrade NixOS independently from switching to the new module architecture as a minor added convenience).

Doing that seems to have no drawbacks.
