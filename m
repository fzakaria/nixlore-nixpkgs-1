From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Sat, 10 Aug 2024 22:21:38 +0000
Message-ID: <323493.c2282299215@nixpkgs.nixlore.dev>
In-Reply-To: <323493@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#issuecomment-2282299215
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The resulting dependencies for the packages `bash-language-server` and `astro-language-server` do not change if `pnpmWorkspace` is set. The hashes and the content of the dependencies is the same, regardless of the value of `pnpmWorkspace`. I think this PR needs rework for the parameter `pnpmWorkspace`.

Thanks for noticing that. I suspect that what me and @pyrox0 experienced back when we initially worked on this PR, was a related to [this upstream pnpm issue](https://github.com/pnpm/pnpm/issues/6300). Perhaps indeed now the workspace support could be simplified. I'm pretty sure though, that for `astro-language-server`, using `pnpm config set dedupe-peer-dependants false` is required, and support for `prePnpmInstall` was added here as well.

Hence for now, I think we'll have to wait for more packages that use pnpm workspaces to aggregate in Nixpkgs, and we can revise this topic.
