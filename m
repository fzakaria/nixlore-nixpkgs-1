From: "RedEtherbloom" <RedEtherbloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Tue, 11 Feb 2025 18:29:22 +0000
Message-ID: <370468.c2651668306@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2651668306
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sillytavern copies default data from `$PWD/default`, now I use `bwrap` to bind its default directory to `$PWD`.
> 
> ```
> 1. Copy config.yaml from default/
> 2. Modify cookieSecret
> 3. Run sillytavern in the folder with the config.yaml via sillytavern --dataRoot=$PWD/data
> ```
> 
> @reactorhype @RedEtherbloom I was wondering if you could test the package again? Thanks for your help.

Thank you! The refresh loop is now resolved on my end, the UI works as normal.

I've spotted one more oddity after cleaning up the testing directory, compared to installing ST manually from staging, the thumbnails(?) of the default bot Seraphina get generated read-only(but for the correct user).
You can find them in the _/data/default-user/characters/Seraphina_ folder.
The permissions should be -rw-r--r--, but end up as -r--r--r--.

Thought I'd mention this just in case. If this is a Nix-specific issue or an upstream SillyTavern issue I cannot tell though.
