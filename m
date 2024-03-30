From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Reformat all nix blocks in markdown files
Date: Sat, 30 Mar 2024 15:49:32 +0000
Message-ID: <299694.c2028155267@nixpkgs.nixlore.dev>
In-Reply-To: <299694@nixpkgs.nixlore.dev>
References: <299694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299694#issuecomment-2028155267
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how well that would work tbh. I checked and I see bloc

Right seems rather complicated to somehow parse those example since they are all different and cannot be parsed into an AST. Without a proper convention.

We need to introduce a good convention for those examples before we try to parse them.

One idea. Since nix doesn't use the fat arrow `=>` we could split the example there and see if the head is parseable.

Since this `=>` is already kind of established. One difficulty is that we would need some context awareness to make sure `=>` comes after the expression. (Means we have to custom build our own nix example parser :smile:  )
