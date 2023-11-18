From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 11:52:58 +0000
Message-ID: <267640.c1817487857@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817487857
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YellowOnion Looks like your bcachefs PR broke my config (just landed in nixos-unstable). Getting ``ENOKEY`` when using the previous default of ``/dev/sdXx:/dev/sdZz``.
It's not a hard fix, (Just have to use ``UUID=`` syntax with ``bcachefs show-super /dev/sdXx``'s external UUID but I think we're going to have to address it in either this PR or another.
Also getting this on boot. Not sure if we can pipe these errors to not show without losing actual errors.
![283996926-6fd43839-b6d6-42eb-8c7b-8efbdf7da1c0](https://github.com/NixOS/nixpkgs/assets/93990818/dd7cd505-cba6-43ea-96f7-48568f0d10f9)
Edit: Now I know why this wasn't showing up before... I very dumbly forgot to overlay the ``bcachefs`` module.
