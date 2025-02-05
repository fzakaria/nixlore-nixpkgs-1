From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rke2: package all upstream releases and mirror versions transparently
Date: Wed, 05 Feb 2025 09:25:09 +0000
Message-ID: <379547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379547
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RKE2 has a release for every active Kubernetes version, meaning that there are always 4 active versions (e.g. `v1.29.13+rke2r1`, `v1.30.9+rke2r1`, `v1.31.5+rke2r1` and `v1.32.1+rke2r1`). This is very similar to how k3s is released. In addition, there are [release channels](https://docs.rke2.io/upgrades/manual_upgrade?_highlight=channel#release-channels) (i.e. stable and latest), which point to one of the active versions, e.g. `stable` points to `v1.31.5+rke2r1` and `latest` to `v1.32.1+rke2r1`.

There also was a `testing` channel previously, however, it has been out of order since `v1.18.9-beta22+rke2` in 2020 (see https://github.com/rancher/rke2/issues/7610).

Nixpkgs currently provides `rke2_stable`, `rke2_latest` and `rke2_testing`. However, it's much closer to upstream when every active release has a version in nixpkgs and `latest` and `stable` are aliased to the respective package version. This is also how k3s works in nixpkgs.

Let me know if you have any thoughts on this.

@zimbatm @stefan-bordei @mogeko @frederictobiasc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379547
