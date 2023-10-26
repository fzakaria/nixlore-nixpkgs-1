From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: use electron_27
Date: Thu, 26 Oct 2023 12:01:39 +0000
Message-ID: <263531.rc1373044566@nixpkgs.nixlore.dev>
In-Reply-To: <263531.rc1372800927@nixpkgs.nixlore.dev>
References: <263531@nixpkgs.nixlore.dev> <263531.rc1372800927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263531#discussion_r1373044566
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -8,7 +8,7 @@
>  , nodejs
>  , fetchYarnDeps
>  , fixup_yarn_lock
> -, electron_24
> +, electron_27

> Following the upstream supported version unless there are significant reasons not to do so seems the most logical to me, but my opinion is not that strong.

It's just r-ryantm won't bump that right now and trying to make the update script handle that such that it does would take work. If we really want I can work on that when I have time though in the next week (but the `electron_27` will have to be moved back into the package args and use a `let electron = electron_27 in ...` or something, idk)

> I haven't tested screen sharing with the electron 27 version, but given the upstream support I would assume it works?

I mean Electron 24 is EOL now so I guess screensharing will just have to be busted if it doesn't 🤷🏻‍♀️

> The main reason for this PR is that `electron_24` has been marked as insecure on `nixos-unstable`.

Yeah I get that! Apologies for not reverting the electron version sooner. I was still gonna merge this PR when I had a chance to test in like an hour, whether the `electron_27` bit was changed or not
