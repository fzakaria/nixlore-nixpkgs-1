From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Wed, 23 Apr 2025 07:21:31 +0000
Message-ID: <400930.c2823306788@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2823306788
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree, we are taking a package that was automatic and adding manual requirements to updating it again.

What "manual requirement" are you talking about? Currently, there *is* a manual requirement (irrlicht rev pin inside of the script) which I'm *removing* to make it more automatic (latest irrlicht whenever new edopro tag is found).

I invite you to run the update on current master via standard means (`nix-shell maintainers/scripts/update.nix --argstr package edopro`), and observe that building the resulting update fails *due to the manual pinning of the irrlicht repo inside of the update script not updating irrlicht*. As is, this just *doesn't* work for automatic updating. Removing the pin inside of the script *should* make it work again (sans changes that the `updateScript` can't handle, like having to remove the `patches` entry).

> We should use a bot like @r-ryantm to update the package automatically.

@r-ryantm runs the script on a schedule. It will run into the aforementioned build error, and should thus never open a bump PR on its own, because it (correctly) assumes that the update is borked.

> If I enjoyed updating packages manually I wouldn't have wrote the update script.

You'll need to keep up with upstream releases anyway, whether by following the repo or by periodically running the `updateScript` of packages you maintain (`nix-shell maintainers/scripts/update.nix --argstr maintainer redhawk`) to look for any issues. `updateScript`s can be broken by upstream changes. Derivations can need extra changes that the automation can't do for you. Manual work is inevitable, you can only delay it. And right now, this needs manual work :slightly_smiling_face:.

> I just forgot to add the bot.

You cannot "add" the bot. The bot runs automatically. It runs `.passthru.updateScript`, or if that's missing, look for (IIRC) newer versions on Repology and the likes. Neither can currently handle (I repeat):

- The `patches` entry now being part of the updated `src`, leading to a patch application error, so the build fails
- Irrlicht *never* getting updated as part of the current `updateScript`, which leads to a build error due to the library being too outdated for the new release, so the build fails
