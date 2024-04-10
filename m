From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glibc: 2.38-44 -> 2.39-5
Date: Wed, 10 Apr 2024 19:59:11 +0000
Message-ID: <287594.c2048336045@nixpkgs.nixlore.dev>
In-Reply-To: <287594@nixpkgs.nixlore.dev>
References: <287594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287594#issuecomment-2048336045
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke the use of `pkgs.pkgsCross.gnu64.stdenv.cc` on Darwin. The new `2.39-master.patch` tries to create a file named `ADVISORIES` and a directory named `advisories`, which conflict on a case-insensitive filesystem. The old `2.38-master.patch.gz` appears to have not created the file `ADVISORIES`, so it didn't have this problem.
