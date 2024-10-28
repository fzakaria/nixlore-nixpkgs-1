From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_texlive_2023_=E2=86=92_texlive_2024?=
Date: Mon, 28 Oct 2024 02:57:36 +0000
Message-ID: <350953.c2440436425@nixpkgs.nixlore.dev>
In-Reply-To: <350953@nixpkgs.nixlore.dev>
References: <350953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350953#issuecomment-2440436425
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mirkolenz 
Using -final distributions had origins in availability of tarballs that need to be downloaded. We have only "recently" started using texlive.info and haven't tried to rely on it for release yet. (During update to 2024 it temporarily banned me, possibly because of some request rate restriction.) As far as bugs go, there probably won't be a snapshot that is bug free. If we want to ensure good user experience, moving slower and fixing bugs in individual packages is the way to go. So, if you have a problem with `acro`, please file an issue for that. Having said that, there is no "rule" why we can not do what you propose. Ideally, that would come with some extra maintainer hands to help with that.

Also, feel free to test #351790, you can pin it as (replace `pr/texlive_2024` with commit hash, if you prefer):
```nix
(import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/pr/texlive_2024.tar.gz) {}).texliveFull
```
