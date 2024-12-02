From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 23:17:16 +0000
Message-ID: <361114.r2474102193@nixpkgs.nixlore.dev>
In-Reply-To: <361114@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#pullrequestreview-2474102193
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall the current implementation is good, but I think we could take this a step further

The way this is actually a function (and even takes arguments like `name` and `version`) lead me to believe this was more akin to `symlinkJoin` or `linkFarm`, where it would just create a store path with the specified folder structure + extra commands; but obviously this isn't the case

I think a much better approach here would be to base this off other application wrappers, using CLI arguments and environment variables over a traditional Nix function -- sorta like [wrapGAppsHook](https://github.com/NixOS/nixpkgs/tree/f5308303dd77929fedee7dcf0c65a50b09eba67c/pkgs/build-support/setup-hooks/wrap-gapps-hook). This would hopefully make things a bit less confusing (as you would no longer be dealing with a Nix function to create a script wrapper that will also have it's own arguments), composable, and be a bit more efficient by allowing all derivations to use one `writable-dir-wrapper` rather than building a new one each time

I'm not going to block on a complete rework like this though, as the actual reviews I left would make this Good Enough ™️ IMO, but I would really encourage giving it a try. Let me know if I can help :)
