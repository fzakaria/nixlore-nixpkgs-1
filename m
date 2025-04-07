From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Mon, 07 Apr 2025 14:04:17 +0000
Message-ID: <384708.c2783460045@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2783460045
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes it says `these 158 derivations will be built:`

Ah, that's a good hint: that means it'll build 157 things aside from pyqt5. This can be caused by 2 things: because your change triggered rebuilds further 'up the chain', or because you're starting with a commit that relies on some derivations that haven't been built by Hydra yet. The former is sometimes impossible to avoid. For the latter, make sure you're not basing your changes on the `master` branch of nixpkgs, but use a branch like `nixos-unstable` instead. Could you share your branch?
