From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.17.0 -> 1.18.0
Date: Fri, 24 May 2024 07:18:31 +0000
Message-ID: <313904.c2128773081@nixpkgs.nixlore.dev>
In-Reply-To: <313904@nixpkgs.nixlore.dev>
References: <313904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313904#issuecomment-2128773081
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW normally r-ryantm does the job on this package and we only test if it runs then merge using the bot if OK.

@lucasew If r-ryantm works I'll stop doing manual version bumps on bruno. But when the bot fails to build the updated package for some reason and doesn't post a PR, how do we know it happened and we need to fix something? Is there some hydra-like UI for the bot that shows which packages it failed to build?

I see that @mattpolzin got `sha256-RwTJhMMdJHgsJYaFSRgdyFEOOosgIkQArUs+6iYXNnE=` on aarch64-darwin and @lucasew got `sha256-QIew...` (on aarch64-darwin too or x86_64-darwin?) hashes which are different. Do you consistently get those hashes or they are different every time? If they are consistent, we could provide different hashes for different architectures, just like how binary packages do it.

It builds on both linux arches for me, so it must be a darwin issue, but I don't have that to test it. Can you check the diff of the generated `package-lock.json` files?

Result of `nixpkgs-review pr 313904` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bruno

Result of `nixpkgs-review pr 313904` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bruno
