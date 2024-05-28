From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 06:37:48 +0000
Message-ID: <315149.c2134450979@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134450979
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had written it earlier: [#315149 (comment)](https://github.com/NixOS/nixpkgs/pull/315149#discussion_r1616297246)

Sorry, I missed this conversation since it has been resolved and hidden.

> But if we do that, should we change it to `steam.fontDirectories`?

I'm not sure. If we use `listOf path`, my original idea is to rename `fonts.packages` and `programs.steam.fontPackages` together, keeping the name of these two options consistent. But I think changing one of these options first is totally OK.

> 5. (optional) Rename `fonts.packages` to some other name like `fonts.directories`, and rename `programs.steam.fontPackages` to `programs.steam.fontDirectories` in a separate PR.

But if we do this. Since the option will reach `nixos-unstable` after <https://hydra.nixos.org/eval/1806566> passes. If we use `listOf path`, change the option name to `fontDirectories`, `mkRenamedOptionModule` might be needed? I'm not sure about that.
