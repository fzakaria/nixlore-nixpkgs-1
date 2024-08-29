From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Thu, 29 Aug 2024 15:41:05 +0000
Message-ID: <335277.c2318182100@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#issuecomment-2318182100
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe we’d want to do something like this:
> 
> ```
> emily@yuyuko ~/D/nixpkgs ((ac547f3d))> rg 'priority = .*\.priority.*[-+]' | cat
> pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix:    priority = (lomiri-system-settings-unwrapped.meta.priority or 0) - 1;
> pkgs/tools/networking/inetutils/default.nix:    priority = (util-linux.meta.priority or 5) + 1;
> ```
> 
> Not sure whether it should go in `vim` or `tinyxxd`. (Probably the latter, actually, so we don’t interfere with e.g. `vim` vs. `neovim`.)

Agree that this priority thing should go in `tinyxxd`. 

After taking a look through the tree about priority, it's a bit confusing. I had the idea that higher priority numbers are preferred. Nope! The lower the better.

1. `nix-env` and `nix profile` are the source of the priority thing. The code is here: https://github.com/NixOS/nix/blob/b89eca9aecc69d4dfc0f0afd9353c126eb7b5858/src/nix/profile.cc#L47. Note the default priority is 5.
2. The only documentation on priority ordering I was able to find was in the source code for Nix. https://github.com/NixOS/nix/blob/b89eca9aecc69d4dfc0f0afd9353c126eb7b5858/src/nix/profile.cc#L465-L480
3. `nixpkgs` thinks that "low priority" is 10. https://github.com/NixOS/nixpkgs/blob/8843893c9b842fcac17263a5700ee496e2cbee7f/lib/meta.nix#L159
4. `buildEnv` thinks that default priority is 5. https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/default.nix#L71
5. These `or 0` think that the default priority is 0. Since lower numbers are better, `+` or `-` for these usually don't matter: it'll be high priority since very few packages set the priority.

What a mess!

I opened #338223 to try to make it neater.
