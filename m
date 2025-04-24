From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.45.3 -> 0.46.4
Date: Thu, 24 Apr 2025 19:07:49 +0000
Message-ID: <399709.c2828610999@nixpkgs.nixlore.dev>
In-Reply-To: <399709@nixpkgs.nixlore.dev>
References: <399709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399709#issuecomment-2828610999
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the documentation [here](https://tech.anytype.io/how-to/self-hosting). The components are packaged [here](https://github.com/autrimpo/nixpkgs/tree/any-sync); there's also another branch with `any-sync-node` updated to 0.6.0. Deploying those as systemd units is pretty straightforward, it just takes a lot of configuration which I haven't yet done any work to simplify. I used the `any-sync-network` tool to bootstrap the config then translated and deduplicated it in Nix to have an idea what a module interface might look like. You also need redis with the bloom filter extension, which isn't packaged in nixpkgs. Since packaging that looked like a pain, I'm using valkey with valkey-bloom (not in nixpkgs either, packaged inline, but it's Rust so it's pretty easy).

I wasn't aware of the linked project but that looks like a much more approachable solution for single-user selfhosting. How is it working for you so far? Also, if you're on Matrix, feel free to contact me there so that we don't spam the PR.
