From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.{idea,pycharm}-community-src: 2024.3.1.1 -> 2025.1.1.1, refactor
Date: Wed, 04 Jun 2025 16:18:06 +0000
Message-ID: <402057.c2940633280@nixpkgs.nixlore.dev>
In-Reply-To: <402057@nixpkgs.nixlore.dev>
References: <402057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402057#issuecomment-2940633280
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you fix fsnotifier while you're at it?
There is actually a separate package with a patch for hard links:
https://github.com/NixOS/nixpkgs/blob/d0be8ff24246bb5101b4c1f5cf451f99bf2650de/pkgs/by-name/fs/fsnotifier/package.nix#L19
And here it is build as is:
https://github.com/NixOS/nixpkgs/blob/1ddf34e437797bcc4a9dd9713cf0c782f90ae3c1/pkgs/applications/editors/jetbrains/source/build.nix#L116

Without the patch, fsnotifier just fails all the time. Other than that, PyCharm Community works fine for me when built with changes based on this PR.
