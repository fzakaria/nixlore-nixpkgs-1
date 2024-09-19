From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Thu, 19 Sep 2024 19:39:15 +0000
Message-ID: <341219.c2362035970@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362035970
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's still weird that it's causing Lix & Nix to crash though 😕 - especially since it wasn't crashing before this PR.

It looks like `pkgs.writeClosure` puts paths into `exportReferencesGraph.graph` without filtering out `null` values, so when it tries to use structured attrs, Lix/Nix fails to serialize them. Any `null` values should maybe be filtered out here <https://github.com/NixOS/nixpkgs/pull/341219/files#diff-29fdd23ac6e31e9ab0c7c40726bd3269b2653b71d528d69997d7b0e58e6ef0c9R70>
