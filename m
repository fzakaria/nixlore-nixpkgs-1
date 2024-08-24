From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Sat, 24 Aug 2024 13:04:27 +0000
Message-ID: <334903.c2308389399@nixpkgs.nixlore.dev>
In-Reply-To: <334903@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#issuecomment-2308389399
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I prefer a separate service even if it's not strictly necessary since it can be restarted by `nixos-rebuild` independently of `ollama.service`. Thus it can immediately begin downloading any new models whenever `loadModels` is changed without having to restart `ollama.service` as well.

I like being able to experiment with new models on the fly, not having to restart the main service -> I totally agree on that.

This PR solves the previously discussed issue 👍
Even if it might be possible to create a better "nixified" solution for the issue, I really like it for now:
It quickly fixes a problem without being overly complicated.

Not pulling the models through the nix build also has it's advantages:
* my models folder is ~80GB large
* I don't want to download those models when building my systems on our CI/CD server
* quicker build / pulling models in the background

Since the downloads are heavily bottlenecked by a single thread, creating multiple jobs greatly improves the total download time.

Thank you for the fix! 👍
