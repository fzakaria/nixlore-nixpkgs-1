From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-server: 25.1.0 -> 25.3.1; adapt to git repo restructuring
Date: Sat, 08 Mar 2025 07:54:02 +0000
Message-ID: <386680.c2708104874@nixpkgs.nixlore.dev>
In-Reply-To: <386680@nixpkgs.nixlore.dev>
References: <386680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386680#issuecomment-2708104874
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really bothered by which PR is merged as long as the package is updated, but I do have a few comments about the differences 😊

> - This PR copies the whole `actualbudget/actual` repo into `$out/lib/actual`, while #386354 copies only `packages/sync-server` subdirectory. IMHO, it's more fool-proof to copy the whole repo, since it's possible that there will be cross-references between packages in the same repo in the future (judging from the plan to [deprecate `@actual-app/web` package on NPM](https://actualbudget.org/blog/release-25.3.0)).

I'm in disagreement with this statement. It's just as likely that a change upstream will cause a breakage that won't be discovered until runtime because the directory was copied wholesale. If the location of `app.js` is changed, or for that matter `sync-server`, this won't cause a build time error if everything is copied

I also don't think there's any evidence that more cross-references will happen, since they're removing one and it seems the work is aiming to consolidate everything in fewer repos and packages

As a general practice I believe it's important to limit the amount of unnecessary storage that is required on the users computer. There's a difference of approximately 40mb between the builds, which admittedly is not a lot, but over hundreds of packages and tens of generations that adds up - especially if a user only has a 250gb harddrive

I don't think there's really any strong evidence to go with one solution or the other though

> - This PR also contain `NODE_PATH` fix, while #386354 doesn't.

~~Calling it a fix is maybe overselling it a bit 😅~~

~~It's an aesthetic change and doesn't make any functional difference~~

edit: I was wrong, the path was set incorrect, which I missed
