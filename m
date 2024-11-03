From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened module breaks boot.
Date: Sun, 03 Nov 2024 22:34:47 +0000
Message-ID: <343516.c2453602216@nixpkgs.nixlore.dev>
In-Reply-To: <343516@nixpkgs.nixlore.dev>
References: <343516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343516#issuecomment-2453602216
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping. Unfortunately while “active contributor” and “contributor this module” are both true, “active contributor to this module” isn’t quite :) The hardened profile isn’t in an ideal state and needs a lot of work. I do think we should have a good hardened profile, and I’d like to work on that, but I perennially have higher‐priority tasks that mean I haven’t touched it in years. Some of the settings it adjusts can actually make security worse; e.g. turning off `security.unprivilegedUsernsClone` is inadvisable on a normal desktop system, as it interferes with browser sandboxing. It may be worth considering how much you benefit from the profile.

`page_poison=1` has come up as a suboptimal option to be setting in conjunction with the hardened kernel we use before, in https://github.com/NixOS/nixpkgs/issues/90704. Perhaps it would be worth trying to address that in the hopes that it may accidentally fix this issue. Failing that, did this work for you previously and then break? If so, I suspect that it will probably take a `git bisect` over Nixpkgs (remember to use `--first-parent`) to find out why.
