From: "kyu08" <kyu08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-make: 0.9.0 -> 0.11.0
Date: Fri, 15 Dec 2023 12:24:41 +0000
Message-ID: <274362.c1857802707@nixpkgs.nixlore.dev>
In-Reply-To: <274362@nixpkgs.nixlore.dev>
References: <274362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274362#issuecomment-1857802707
X-GitHub-Login: kyu08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry about `fzf-make` does not work fine on certain situation.

> Because I quickly realized that this doesn't work well with advanced makefiles.

@Ma27 
If you don't mind, could you provide actual makefiles? I want to find out the cause and fix it.

--- 
(EDIT)
Thanks to [@Sigmanificient 's help](https://github.com/kyu08/fzf-make/issues/150), I found out a bug. It was because fzf-make can not interpret `include` directive includes variable like -include $(DEP).
Also, if file path that not exist is specified with `include` directive, fzf-make panics.
I will fix this bug and release new version in few days.
