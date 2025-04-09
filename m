From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.latest: 2.26 -> 2.28
Date: Wed, 09 Apr 2025 10:40:56 +0000
Message-ID: <396773.c2789228840@nixpkgs.nixlore.dev>
In-Reply-To: <396773@nixpkgs.nixlore.dev>
References: <396773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396773#issuecomment-2789228840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a problem with the new monolithic packaging introduced in https://github.com/NixOS/nixpkgs/pull/393509.
For contrast, `nix-build -A nixVersions.git --argstr crossSystem aarch64-linux` works.
It seems that the test-related subprojects are attempted to be built, which they shouldn't.
