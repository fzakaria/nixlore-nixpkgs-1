From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: allow user to provide version info
Date: Tue, 18 Mar 2025 13:31:29 +0000
Message-ID: <376435.c2733242589@nixpkgs.nixlore.dev>
In-Reply-To: <376435@nixpkgs.nixlore.dev>
References: <376435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376435#issuecomment-2733242589
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyways, I kinda gave up on using Wolfram through nix anyways. As much as I dislike installing packages not through a package manager, having it neatly packed within nix got outweighed by downsides pretty soon:

1. Using nix-installed software outside of NixOS results in broken opengl. So geographic maps and 3D plots result in Wolfram crashing for me, unless I jump through hoops like https://github.com/nix-community/nixGL. The issue is well-known and is turning 10 years old soon: #9415 with no sign of progress at all, so who knows how many more years until it's fixed.
2. You can't use a newer version of Wolfram without jumping through hoops until the maintainers update it in nixpkgs. Judging by complete radio silence on pretty much all Wolfram/Mathematica-related issues/PRs (#376435, #376395, #347648, #312742, #347090, #376429), this might not be happening any time soon.
3. `webdoc = false` is broken, and offline documentation isn't even installed: #376429. Probably not a big deal if you have an internet connection, and can view it online, but:
4. Something is broken with how kde-open and/or Wolfram are packaged with Nix, so sometimes you cannot open documentation by pressing F1: #312742.

---

Apologies if my previous (and maybe current) message sounds harsh towards the maintainers. I understand that it's not an easy or a pleasant job, and they don't even get paid for it. But it's just that from the user's perspective you get a subpar experience (compared to just using the official installer) with annoying bugs that may or may not get fixed, and even if they will, there is no indication to when (even approximately). And there is also a delay of unknown length between a new version of Wolfram coming out and you being able to use it through Nix.

Though, funnily enough, with 14.2.0 the delay might be for the better, as I found it to be more broken than 14.1.0. The reason is that they started to work on dark/light themes, but the support is only partial right now, so some UI elements are stuck on the light theme, while others correctly detect me using a dark theme. So I end up with white text (dark theme) on white background (light theme) in some places. Annoying.

This reminds me of my first experience with Qt Creator back in 2021, where it was completely and utterly broken when launched on Ubuntu (GNOME) with dark theme. Ironic, a GUI creation tool having a broken GUI.
