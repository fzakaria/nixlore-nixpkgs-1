From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.30.2 -> 1.31.0
Date: Thu, 22 Aug 2024 13:23:06 +0000
Message-ID: <334417.r2254514337@nixpkgs.nixlore.dev>
In-Reply-To: <334417@nixpkgs.nixlore.dev>
References: <334417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334417#pullrequestreview-2254514337
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> @cafkafk The AppArmor feature-gate; did you introduce that just for testing of "gates-as-attrs"? Can we remove it? :) Note that the CPUManager feature-gate is also deprecated, it just doesn't fail hard yet.

We *shouldn't* remove it, but we should change it to some other feature gate, so that we don't stop testing whether or not feature gates at the very least can be specified without breaking things. This has somewhat broken in the past, so it's nice to keep a watch on it.

Ideally we'd have testing that feature gates also produced their desired behavior, but since they're a moving target, that would have to be remade after each x new version of k8s, which is not the kinda effort I currently care to put into this...
