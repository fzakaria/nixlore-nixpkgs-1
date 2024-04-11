From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Thu, 11 Apr 2024 09:52:53 +0000
Message-ID: <291339.c2049332794@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2049332794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the goal. Though we have all been busier this cycle.

One thing people could help with is evaluating the hydra failures. Unfortunately, we currently do not have the [sophisticated tooling of ZHF](https://github.com/NixOS/nixpkgs/issues/230712) (something to look for future cycles) so it would probably have to be done manually:

1. look at the ~~latest evaluation~~ in the [jobset](https://hydra.nixos.org/jobset/nixpkgs/gnome) (:warning:  currently it is unfinished so please wait before proceeding)
3. check the _newly/still failing jobs_ tab, look for red crosses ❌ (you can remove the grey ones by running the following in browser console `document.querySelectorAll('.build-status[title="Dependency failed"]').forEach((st) => st.parentNode.parentNode.remove())`)
4. open the individual failures' logs
5. check if the failure is a dependency issue or anything that could be caused by this PR (error mentions glib, gtk, gnome, gobject-intropection/g-i…)
6. If so, report it in a comment, or open a PR against gnome-46 branch, if you are able to.

For example, in the latest (unfinished evaluation) the only thing that pops up is:

- [ ] ayatana-indicator-messages https://hydra.nixos.org/build/255863382/nixlog/1 something with gi in tests

**Edit:** I also checked the latest finished eval and nothing problematic there.
