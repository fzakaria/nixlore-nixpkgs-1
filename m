From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.hypothesis: remove enum34
Date: Fri, 21 Mar 2025 14:33:21 +0000
Message-ID: <389263.c2743549540@nixpkgs.nixlore.dev>
In-Reply-To: <389263@nixpkgs.nixlore.dev>
References: <389263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389263#issuecomment-2743549540
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah interesting, so I took a closer look: my dependence of `hypothesis` is through `pytest` which actually overrides it to disable tests:
https://github.com/NixOS/nixpkgs/blob/f9ffac5a3e8db6fa1b9f06e1f70b002c2ba963fb/pkgs/top-level/python2-packages.nix#L63-L72

`python2Packages.hypothesis.override { doCheck = false; }` did evaluate before because it does not depend on `trove-classifiers`. Is it okay to fix the eval by always setting `doCheck = false` (and revert this PR)? 🥺

If not, I am fine with maintaining a local fork. I understand that python2 is deprecated.
