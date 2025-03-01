From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: pass user fonts and icons
Date: Sat, 01 Mar 2025 03:56:44 +0000
Message-ID: <355523.c2691912223@nixpkgs.nixlore.dev>
In-Reply-To: <355523@nixpkgs.nixlore.dev>
References: <355523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355523#issuecomment-2691912223
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair enough, I don't have the time to endlessly rebase this PR or deal with hostility.

Disagreement isn't "hostility", it's just an opinion that this is not the solution. Rebasing also shouldn't be necessary unless there's merge conflicts (I didn't see any `merge-conflict` label).

Anyway, my prior comment was pointing towards something like using a portal implementation (let's say, `xdg-desktop-portal-gnome`) that implements a settings portal, which thereby allows using its own settings (e.g. the `dconf`-based gsettings backend if this portal is used). HM has a `dconf` module, which allows configuring those very settings in a way that aligns with both GTK on the host and in flatpak via this portal.

And my other point was, I don't use HM, but I do use some software installed via `nix-profile`, and I would definitely be surprised if said software interfered with flatpak by overriding its fonts, etc. I believe PRs to nixpkgs should at least prioritise not-surprising NixOS users. And in this case, I believe there should be a workable solution that works for HM users (which this PR is meant to address) that doesn't affect non-HM users.
