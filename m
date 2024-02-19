From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Mon, 19 Feb 2024 08:42:46 +0000
Message-ID: <288790.c1951956041@nixpkgs.nixlore.dev>
In-Reply-To: <288790@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#issuecomment-1951956041
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, gotcha.

The pause image thing is there in the other tests to use this image:

https://github.com/superherointj/nixpkgs/blob/45069973995893aecb9472233b726b2dba801ca4/nixos/tests/k3s/single-node.nix#L70-L72

At the time the test was written, that was necessary to run a pod at all since otherwise the test would try, and fail, to download the pause image from the network.

It looks like the pause image stuff has since changed significantly upstream (i.e. [this](https://github.com/kubernetes/kubernetes/issues/98765) and related threads), and as such it's probably not necessary anymore.

It's definitely not necessary for this test if we only create/delete a secret.
