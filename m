From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Mon, 07 Apr 2025 14:24:33 +0000
Message-ID: <384708.c2783524727@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2783524727
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, that's a good hint: that means it'll build 157 things aside from pyqt5. This can be caused by 2 things: because your change triggered rebuilds further 'up the chain',

haha! I think this is it, so I created a patch for wheel because setuptools depends on it then I tried to build pyqt5. is there a better way to do this? 🤔 

> or because you're starting with a commit that relies on some derivations that haven't been built by Hydra yet. The former is sometimes impossible to avoid. For the latter, make sure you're not basing your changes on the `master` branch of nixpkgs, but use a branch like `nixos-unstable` instead. Could you share your branch?

Yes my branch is based of master, let me switch to `nixos-unstable` and test again.
