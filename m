From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dashy-ui: The engine "node" is incompatible with this module.
Date: Sun, 05 Jan 2025 22:38:20 +0000
Message-ID: <370453.c2571774217@nixpkgs.nixlore.dev>
In-Reply-To: <370453@nixpkgs.nixlore.dev>
References: <370453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370453#issuecomment-2571774217
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar as the creator of `yarnBuildHook`, would you mind weighing in on this?

So as it turns out, this is a combination of issues.

- First of all in [the upstream package definition](https://github.com/Lissy93/dashy/blob/0b1af9db483f80323e782e7834da2a337393e111/package.json#L74), where the node version is constrained to node major version 16 through 21. The previous link is from the same revision as in nixpkgs, but it has not been updated on later versions yet. This is on the tail end of the NodeJS EOL table, but still supported when it comes to security fixes for a while yet.
- Secondly the package definition in nixpkgs does not currently pin a node version. It currently uses `nodejs`, which points to the current latest LTS of 22.x. Changing this to `nodejs_20` _should_ fix things, but in this case it doesn't due to the yarnHooks:
- `yarnBuildHook` [pulls in `nodejs` and `nodejs-slim`](https://github.com/NixOS/nixpkgs/blob/289a4c663159d2332b3a513220a4a3adb2944c79/pkgs/build-support/node/fetch-yarn-deps/default.nix#L12-L13), which again points to 22.x, aka the latest LTS. This causes the build to fail since even after locking the _package_ to node 20, `yarn build` uses the input from `yarnBuildHook`, which is v22.x.
- As it currently stands, `dashy` seems to be the outlier when it comes to yarnHooks - [nothing else](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22yarnBuildHook%2C%22&type=code&p=2) appears to pin a specific node version. Since the yarnHooks are relatively new, I suspect this issue hasn't cropped up before, as there doesn't seem to be a standard way to change the node version in the yarnHook itself. I could probably hack something together with overrides, but I wanted to check with the maintainer (if there is such a thing for build support) beforehand.

As of right now I haven't looked into hacking something together, so the best solution currently is to stay on an older revision of nixpkgs. I'll revisit this in a bit if there isn't any feedback from @doronbehar so the package builds at the very least.
