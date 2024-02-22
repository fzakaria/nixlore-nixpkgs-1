From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Thu, 22 Feb 2024 19:16:34 +0000
Message-ID: <283083.c1960093639@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1960093639
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you assuming that the git command that you pasted would return exit code 0 if the commit is contained? That is not the case: it returns exit code 0 either way. It'd print the branch name if the commit was actually contained, which it does not. This command also assumes that the commit is merged with a merge commit and retained its original commit hash, but that isn't the case: it was [merged with rebase](https://github.com/NixOS/nixpkgs/commit/cc58770a4c6dab0aa59fb3a107b83117d4c276b5).

I suggest to just check the source file instead:

https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/development/libraries/ffmpeg/6.nix

Which clearly still doesn't contain the fix, yet. The fix is currently only present on `staging` and `staging-next`:

https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/libraries/ffmpeg/6.nix

https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/development/libraries/ffmpeg/6.nix

You can use the expression that I pasted above as a stop-gap in the mean time.
