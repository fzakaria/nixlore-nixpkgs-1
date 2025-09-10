From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Wed, 10 Sep 2025 12:52:27 +0000
Message-ID: <325793.c3274854958@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-3274854958
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use direnv in many projects, I don't want projects deciding for me how I should use it. Do note that you're ignoring the use case where people want to customize the envrc file because they want to use *more* direnv rather than less. They now had to fight Git to not accidentally submit their changes upstream nor have it erase their changes locally.

I did not suggest to have the setup hook automatically `direnv allow`, only set up the envrc file.

While an automatic `direnv deny` setup hook sounds good, it would only be a solution for those who do not want to use direnv with Nixpkgs specifically, not for those who have their own custom envrc. I'm also not sure how it would interact with wanting to use an envrc in specific worktrees, if the setup hook runs more than once then it would override a subsequent manual `direnv allow`.

I just had another thought, my `INVOCATION_DIR` suggestion actually already seems to somewhat exist as shell state. I tried putting the following in `.envrc` and then changing into a subdirectory, which would be a worktree with a {default,shell}.nix seems to work in my testing. The only wonkiness with this kludge is that if the root where the envrc is doesn't have a {default,shell}.nix you do get an error about that.

```
cd -
use nix
```

Maybe this works well enough for you?
