From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s2
Date: Sat, 10 Feb 2024 14:39:35 +0000
Message-ID: <287792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287792
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s2

  - Release: https://github.com/k3s-io/k3s/releases/tag/v1.29.1%2Bk3s2

  - Fixes #286072

k3s_1_28: 1.28.6+k3s1 -> 1.28.6+k3s2

  - Fixes #287834

Noteworthy change:
- K3s now has a runtime check for Kubernetes's Go version:
  >    -X ${PKG}/pkg/version.UpstreamGolang=${VERSION_GOLANG}
  References:
  - https://github.com/k3s-io/k3s/pull/9054
  - https://github.com/k3s-io/k3s/blob/de825845b2f1eca82c19892c327ed274abfa8901/pkg/cli/cmds/golang.go#L15
  - https://github.com/kubernetes/kubernetes/blob/v1.29.1/build/dependencies.yaml#L121

  I have disabled this runtime check by removing the patch that introduced it.
  Being locked to a specific (as in `minor.patch`) go compiler version is undesirable. Considering when it gets out of sync with Nixpkgs, it would be necessary to build a Go compiler exclusively for K3s/K8s. I think this is dumb. Alternatively if we just fake a Go compiler version, then it serves no purpose.

  Checking version in our case should be for `major` version (and never patch). The thing we still need is different. K3s update script still needs a mechanism to pick the correct go builder version major version wise. And we have been doing that manually (and it has always worked fine).

CC @euank @Mic92 @yajo @wrmilling

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287792
base-commit: 89161200d43a42503af0d64d7f9ccdb680a41a3c
