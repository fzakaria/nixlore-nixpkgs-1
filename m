From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2024.1 -> 2024.1.1; plugins update
Date: Sat, 25 May 2024 21:09:19 +0000
Message-ID: <308106.c2131458430@nixpkgs.nixlore.dev>
In-Reply-To: <308106@nixpkgs.nixlore.dev>
References: <308106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308106#issuecomment-2131458430
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a bit to figure out why my `environment.systemPackages = [ pkgs.jetbrains.idea-community ];` version number did not match the version number from the package or this PR, but the reason is this:

https://github.com/NixOS/nixpkgs/blob/eb53d91b4388cf9d631ceeea5941824d5f1c09a6/pkgs/applications/editors/jetbrains/default.nix#L182

And this:

https://github.com/NixOS/nixpkgs/blob/eb53d91b4388cf9d631ceeea5941824d5f1c09a6/pkgs/applications/editors/jetbrains/source/default.nix#L5-L13

Compare the build number with the one listed here:

https://github.com/NixOS/nixpkgs/blob/eb53d91b4388cf9d631ceeea5941824d5f1c09a6/pkgs/applications/editors/jetbrains/bin/versions.json#L43-L50

Until somebody puts in the effort to update the source build, the easy fix is to switch to `pkgs.jetbrains.idea-community-bin`.
