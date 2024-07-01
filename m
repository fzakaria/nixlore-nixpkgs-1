From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Mon, 01 Jul 2024 05:21:43 +0000
Message-ID: <323717.c2199260183@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2199260183
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can generally use `_module.args`, unless you need to `import` them. Though, even `_module.args` can often be mis-/over-used when people are just afraid of learning how to use options properly.

I have experimented with them, but, as far as I can tell, they are equivalent to module options, and suffer from the same problems.

> What do you believe `lib.evalModules` does in the first place?

I have not looked closely at its implementation, however, I have seen discussions about a potential change in that direction. Sorry if I've misconstrued.

> This would be a bad idea for reproducibility.

Would you mind elaborating? I would assume that the argument becomes part of the hash, so two different values would result in different hashes, which wouldn't harm reproducibility.

> These would be even worse ideas, as they throw reproducibility out the window.

How would an unversioned file, containing e.g. just the hostname, harm reproducibility? Nix doesn't even know if it's versioned or not.
