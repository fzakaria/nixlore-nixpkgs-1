From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskellPackages.mkDerivation:_use_patch(1)_--bi?= =?utf-8?q?nary_against_hackage_r=E2=80=A6?=
Date: Sun, 27 Oct 2024 11:11:24 +0000
Message-ID: <279248.c2439970779@nixpkgs.nixlore.dev>
In-Reply-To: <279248@nixpkgs.nixlore.dev>
References: <279248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279248#issuecomment-2439970779
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This idea doesn't work and is based on some misinformation (?) you find on stackoverflow.

The problem with the revised cabal files is that *only some* lines use CRLF line endings which is very bad practice and should probably be fixed upstream. If the file was converted to CRLF line endings in its entirety, `patch` should have now trouble applying diffs since it converts DOS text files to Unix line endings automatically (this feature can be disabled with `--binary`). Presumably because the first few lines in cabal files usually have Unix line endings, this behavior doesn't kick in.
