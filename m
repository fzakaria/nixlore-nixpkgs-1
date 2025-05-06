From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Tue, 06 May 2025 11:43:41 +0000
Message-ID: <402399.c2854264494@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#issuecomment-2854264494
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, okay, what I was saying was different then. It seems like it's because of using `symlinkJoin` instead of (say) an override, which would preserve the store path and ensure it points to the wrapped binary. So going back to what you pointed out regarding replacing all the references to the unwrapped store path, adding a `sed` to `postBuild` might work, I'll play around with that.
