From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: don't build generated plugins on hydra
Date: Tue, 28 Jan 2025 13:07:07 +0000
Message-ID: <377508.c2618951156@nixpkgs.nixlore.dev>
In-Reply-To: <377508@nixpkgs.nixlore.dev>
References: <377508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377508#issuecomment-2618951156
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is one supposed to run a nixpkgs-review if the plugins are not built either ?

Then I propose to block this pull request by https://github.com/Mic92/nixpkgs-review/issues/430 which would add something like `--build-namespace vimPlugins`

Also, do note that `<plugin>.src` should not be affected, so the only thing that user should run is `nvimRequireCheck`.

> all those `buildNeovimPlugin`

#376370 strips out them from generated, so they will be built by hydra

> This is IMO a weak argument. We can wait a few hours/days

Sure, we can. But that's an issue for other developers, an update of vim plugins should not delay update of the entire ecosystem if it is not necessary. And we should not wait for staging cycles if we can avoid it.
