From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint: Version is not compatible with go version 1.24.1
Date: Mon, 24 Mar 2025 12:55:44 +0000
Message-ID: <392149.c2748043100@nixpkgs.nixlore.dev>
In-Reply-To: <392149@nixpkgs.nixlore.dev>
References: <392149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392149#issuecomment-2748043100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently as per the version that nixos is using I see that it is in 1.62.x whereas the latest version is 1.64.x. Requesting the team to update it as soon as possible so that it can be used.

Newer versions contain updated and changed linters which would be a breaking change, hence they are not backported.

> all the commands in golangci-lint should work

Well, yes but no. Upstream has lengthy issues about this and this is mainly an upstream problem. Golangci-lint can only work on go versions equal or lower to the version it was build with. Upstream highly discourages just updating to any newer go version without also updating golangci-lint where we are back to the above problem with breaking changes.

I would recommend that if you require the latest and newest golangci-lint version to get it from nixos-unstable where it is already build with go 1.24 as of https://github.com/NixOS/nixpkgs/commit/6d108f2e07514adb5c7326ec31b57f323beb0109
