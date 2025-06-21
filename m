From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sat, 21 Jun 2025 22:30:10 +0000
Message-ID: <417916.rc2160170730@nixpkgs.nixlore.dev>
In-Reply-To: <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160170730
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -99,17 +99,18 @@ let
>          labels =
>            (getLabels rebuildCountByKernel)
>            # Adds "10.rebuild-*-stdenv" label if the "stdenv" attribute was changed

The "Adds" wording feels off, now that the labels will _always_ be present in the attrset.

Instead we are setting the label's _value_ to true or false, so should we rephrase the comment to reflect that.

Would something like this make more sense:

> Sets "10.rebuild-{linux,darwin}-stdenv" labels to whether the stdenv attribute was changed

Same for further down:

> Set the "11.by: package-maintainer" label to whether all packages directly changed are maintained by the PR's author.
