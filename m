From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Tue, 06 May 2025 11:55:03 +0000
Message-ID: <402399.c2854295684@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#issuecomment-2854295684
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm actually I guess the problem will still arise because the wrapped program would call the unwrapped one, thereby introducing unwrapped code as part of the hook? We'd need some sort of "wrap-propagation" which I can't think of a clean way to do. I guess wrapping is just the wrong approach, and we should stick with the PR as written here.

EDIT: even `finalPackage` may not even work, I'm not sure how to test it.
