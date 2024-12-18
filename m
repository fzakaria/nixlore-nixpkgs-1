From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 18 Dec 2024 16:52:34 +0000
Message-ID: <321026.rc1890554971@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1890295092@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1890295092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1890554971
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/buildGraalvm.nix b/pkgs/development/compilers/graalvm/buildGraalvm.nix

Oh I know the reason, your PR introduces another file called `buildGraalvm` in another path and forgot to delete the previous one (the one inside `community-edition`). So it didn't get any conflicts (because for git there is no conflicts, just a new file) and now we are building from the wrong file.
