From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kio (and more): kwallet dependency, should it be excluded?
Date: Fri, 13 Jun 2025 19:33:10 +0000
Message-ID: <416527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416527
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdePackages.kio` depends on `kwallet` because it's included as a dependency in the [KDE `dependencies.json`](https://github.com/NixOS/nixpkgs/blob/e23c230d5cacec2088de3e54d5547b32db8ed60a/pkgs/kde/generated/dependencies.json#L2553-L2576) that's generated from upstream metadata.

As a consequence, packages like `nextcloud-client` or `keepassxc` that depend on kio for file choosing now pull in kwallet. I think this is bad, because if you're not using KDE as DE you may now have multiple secret managers on your system. I noticed this because I use gnome-keyring on my system, and a JetBrains IDE found the kwallet pulled in by nextcloud-client and attempted to start it, leading to confusion. See also #411721 

I'd argue that a secret manager should only be configured by the DE and not pulled in by a normal application package, so you yourself or your DE can choose your secret manager and to avoid conflicts. Especially because it's quite complicated to get rid of a kwallet pulled in that way (see also https://discourse.nixos.org/t/removing-kwallet-from-system-closure-as-dependency-of-nextcloud-client/65601)

We could remove the kwallet dep for kio (and maybe the other kdePackages depending on it) like so: https://github.com/Eisfunke/nixpkgs/commit/dd5d0382f624dc6eb2add7e7a2597125be7c2a53

I did this on my system for nextcloud-client and it works just fine. Not sure if this would break some unexpected stuff though and whether we'd even want to do this, hence this issue to discuss the matter. If desired, I could open a PR for that commit to get rid of kwallet as dep.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416527
