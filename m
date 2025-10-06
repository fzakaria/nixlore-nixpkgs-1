From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Mon, 06 Oct 2025 18:53:26 +0000
Message-ID: <409010.rc2407984403@nixpkgs.nixlore.dev>
In-Reply-To: <409010.rc2407293330@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev> <409010.rc2407293330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#discussion_r2407984403
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix

`rewriteURL` made sense to apply to `fetchurlBoot` because it's an eval-time feature and `fetchurlBoot` supported `mirror://` too. `hashedMirrors` however is a build-time feature that `fetchurlBoot` doesn't support, so can't be applied here. I tested the command in the PR, works without issues.
