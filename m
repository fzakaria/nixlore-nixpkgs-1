From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: include fonts from system
Date: Wed, 10 Apr 2024 02:22:36 +0000
Message-ID: <302862.c2046342150@nixpkgs.nixlore.dev>
In-Reply-To: <302862@nixpkgs.nixlore.dev>
References: <302862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2046342150
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's some samples below.

1. `config.font.packages`
2. `pkgs.wqy_zenhei`
3. `pkgs.source-han-sans`

In the Chinese text the problem is visible enough:

![swappy-20240409_215134](https://github.com/NixOS/nixpkgs/assets/848000/5b31a52e-f716-4898-b8d1-25dd6af8b8cc)
![swappy-20240409_215619](https://github.com/NixOS/nixpkgs/assets/848000/8b486ad7-f85d-4d72-bb23-810f0fa43dfb)
![swappy-20240409_220237](https://github.com/NixOS/nixpkgs/assets/848000/bd857ffe-cede-4c34-8614-99c5b6a97bed)

In the Japanese text, the problem is worse because it picked a cursive font for kana:

![swappy-20240409_215050](https://github.com/NixOS/nixpkgs/assets/848000/dd8138a7-56ac-47bb-acd5-ff6c424b6574)
![swappy-20240409_215735](https://github.com/NixOS/nixpkgs/assets/848000/053826e2-7c67-4515-b418-43304482d4d9)
![swappy-20240409_220218](https://github.com/NixOS/nixpkgs/assets/848000/5f0660c8-9bab-4e66-a07e-c1456531b32a)

This might not demonstrate my issue clearly depending on your monitor setup, but I think the differences in stroke width are obvious on _my_ monitor at least.

I mean, maybe my eyes are already screwed anyway, but I find sample 1 (what this PR proposes) far more unreadable, at the distance I sit at from the monitor. Sample 2, I could live with it, but @Aleksanaa reported in https://github.com/NixOS/nixpkgs/pull/302591#issuecomment-2043123395 that some other users have issues even with wenquanyi. So to me, the solution would be to document how to override the Steam package and let the user choose whichever font is suitable for their screen.

Or maybe there is some way to apply the fontconfig to Steam as well, for proper control of the fonts chosen. I'll admit I'm not sure how to do that.
