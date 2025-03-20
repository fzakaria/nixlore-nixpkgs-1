From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Thu, 20 Mar 2025 13:30:57 +0000
Message-ID: <391569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oppening this PR as a draft because it is more of a proof of concept design to trigger community feedback that patch destined to be merged as is. At the very least the `comparePhase` should be generalized to check all outputs.

This PR showcase a protection option that helps build trust into tarballs used to build software in our `stdenv`. In particular, with this kind of protection we avoid software supply chain attacks built on malicious maintainer provided tarballs such as the `xz` backdoor.

The idea here is to rebuild xz after the bootstrap from trusted sources. Given that xz is reproducible, if it doesn't produce the same results as the xz built during the bootstrap, something is wrong.

I discuss this proposition and alternatives at great length [in this blog post.](https://luj.fr/blog/how-nixos-could-have-detected-xz.html)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391569
base-commit: 987a09633445ee2b2fc9310ea24de0c6935d1b53
