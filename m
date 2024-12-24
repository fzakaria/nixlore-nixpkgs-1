From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixos/k3s: use same k3s package in multi-node test
Date: Tue, 24 Dec 2024 09:55:44 +0000
Message-ID: <367862.c2560924434@nixpkgs.nixlore.dev>
In-Reply-To: <367862@nixpkgs.nixlore.dev>
References: <367862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367862#issuecomment-2560924434
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be backported because it fixes a violation of the kubernetes version skew policy in the multi node test. The violation causes the test to be very flaky (it fails almost every time) with recent k3s/kubelet versions. See https://github.com/NixOS/nixpkgs/pull/352182, https://github.com/NixOS/nixpkgs/issues/354211 and https://github.com/NixOS/nixpkgs/pull/355964 for further information.

Currently, the multi node test fails for k3s backports due to this, see https://github.com/NixOS/nixpkgs/pull/367661 and https://github.com/NixOS/nixpkgs/pull/367660

@NixOS/k3s
