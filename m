From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] k3s: fix update script for 1.26, 1.27
Date: Fri, 15 Mar 2024 13:52:01 +0000
Message-ID: <296155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296155
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: fix update script for 1.26, 1.27
k3s: pin go version to k3s go.mod
k3s: remove restriction on runtime checking of golang version
k3s_1_27: 1.27.9+k3s1 -> 1.27.11+k3s1
k3s_1_26: 1.26.9+k3s1 -> 1.26.14+k3s1

In nixpkgs, to update:
> pkgs/applications/networking/cluster/k3s/update-script.sh "26"
> pkgs/applications/networking/cluster/k3s/update-script.sh "27"

To test build:
> nix build .#k3s_1_27.passthru.tests.{single-node,multi-node,etcd}
> nix build .#k3s_1_26.passthru.tests.{single-node,multi-node,etcd}

---
GitHub: https://github.com/NixOS/nixpkgs/pull/296155
base-commit: 8cac26901ac9211cc537d1f9a848db4553f7180f
