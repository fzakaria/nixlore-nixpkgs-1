From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Fri, 14 Mar 2025 22:35:05 +0000
Message-ID: <389363.c2725914575@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2725914575
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does seem to work the same way as it already did in nixpkgs. One thing though, its startup time is *really* sluggish compared to using `flatpak run com.logseq.Logseq` (this is of course `0.10.9` but oh well). This also seems the case when running `0.10.9` from stable nixpkgs (with `NIXPKGS_ALLOW_INSECURE=1 nix run github:nixos/nixpkgs/nixos-24.11#logseq --impure`) though: the flatpak starts in a few seconds, but both nix versions need almost half a minute on my machine.

This also seems the case when using `electron static/out/resources/app` on a non-nix build on master OR tag `0.10.9` (not counting shell init time)...

It's still slow when I do `electron /var/lib/flatpak/app/com.logseq.Logseq/current/active/files/logseq/resources/app/` though, so the flatpak build doesn't seem to be special when it comes to startup time.

It doesn't help to pack `resources/app` in an asar (this isn't Windows, after all 😆 ).

This might just be the case because [zypak](https://github.com/refi64/zypak) reduces startup time or something.

But still it might be worth it trying to match flatpak at a more reasonable startup time...

Anyways as an MVP, you have my blessing! 👍🏼
