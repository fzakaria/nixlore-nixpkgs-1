From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to choose between gpl3Only and gpl3Plus, deprecate gpl3
Date: Tue, 16 Apr 2024 10:34:23 +0000
Message-ID: <304000.c2058770125@nixpkgs.nixlore.dev>
In-Reply-To: <304000@nixpkgs.nixlore.dev>
References: <304000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304000#issuecomment-2058770125
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't think changing every instance of gpl3 to gpl3Plus or gpl3Only is practical, however, it should be possible to make a CI check that fails if a PR adds *new* packages with a deprecated license,  at least if the package is added under by-name, which most new packages should be.

basically just use some git diff-tree magic to list the files that were changed/created, then do callPackage on any of those under by-name, and check the license.
