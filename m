From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 11 Sep 2024 23:19:12 +0000
Message-ID: <339384.c2344928380@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2344928380
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall @Aleksanaa 
I tried for a long while to extract the polkit action file automatically with `ts-node` but for the life of me I could not get it to work. On top of having to patch in `export`, I also had to patch package.json with `{"type": "module"}` to get ESM to work and even with every combination of cli flags I could think of I still had errors with resolving imports. So I gave up and commited a solution using awk which altho maybe slightly more fragile is honestly simpler anyways. If one of you can get the `ts-node` solution to work though I'm all for it. (I'm also not a js/ts guy so I might have missed something.)
