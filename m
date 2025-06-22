From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sun, 22 Jun 2025 16:18:46 +0000
Message-ID: <417916.rc2160394627@nixpkgs.nixlore.dev>
In-Reply-To: <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160394627
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -31,10 +31,10 @@ let
> [...]
> -          labels: [
> -            "10.rebuild-darwin: 1-10",
> -            "10.rebuild-linux: 1-10"
> -          ],
> +          labels: {
> +            "10.rebuild-darwin: 1-10": true,
> +            "10.rebuild-linux: 1-10": true
> +          },

If I were nit-picking, I'd suggest this use the same format as the `getLabels` example; as-is this doesn't demonstrate that _all_ labels will be present as either `true` or `false` values.

Having a few `false` examples and a `# [...]` would help imply this.
