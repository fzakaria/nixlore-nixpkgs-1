From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Wed, 11 Sep 2024 16:29:15 +0000
Message-ID: <341087.c2344128542@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2344128542
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsCross is not generally intended to be used in Nixpkgs like that (there are some exceptions) — it's a layering violation and also slow, so the symlinkJoin approach would not be a good way to solve this.

An --enable-all package is fine if somebody can get it working — it seems like we're still talking around the fact that this used to work, doesn't any more, but nobody has checked why, but it's still unclear to me what makes limine special here, because as noted above, the user being able to avoid using pkgsCross just for limine doesn't really help much when they'll still need cross compilers for the rest of their OS.
