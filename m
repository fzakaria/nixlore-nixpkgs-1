From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Mon, 30 Dec 2024 22:38:11 +0000
Message-ID: <288898.c2565977785@nixpkgs.nixlore.dev>
In-Reply-To: <288898@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#issuecomment-2565977785
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I tried rebasing this patch on for JUCE 8 and ran into font-related assertion failures and NULL-derefs with missing dynamic libraries. Your JUCE 7 version also complained about fonts but it seems like JUCE recently changed how they link/load the Xorg libraries.

Here's the changes I had to make to get Projucer to start with JUCE 8: :slightly_smiling_face: 

https://github.com/Mrmaxmeier/nixpkgs/blob/4736c2e41ee08faf28bd4a2eecd6551ebdbcc4ad/pkgs/development/misc/juce/default.nix#L150-L166
