From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Add the eval summary as a comment
Date: Tue, 03 Dec 2024 06:36:36 +0000
Message-ID: <361061.rc1867129771@nixpkgs.nixlore.dev>
In-Reply-To: <361061.patch.38003ce53b48@nixpkgs.nixlore.dev>
References: <361061@nixpkgs.nixlore.dev> <361061.patch.38003ce53b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361061#discussion_r1867129771
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -267,3 +267,21 @@ jobs:
> [...]
> +          "## [Eval summary](https://github.com/" + env.GH_REPO + "/actions/runs/" + env.GITHUB_RUN_ID + "?pr=" + env.NUMBER + ")\n\n" +
> +          "- Added packages: " + (.attrdiff.added | length | tostring) + "\n" +
> +          "- Removed packages: " + (.attrdiff.removed | length | tostring) + "\n" +
> +          "- Changed packages: " + (.attrdiff.changed | length | tostring) + "\n" +
> +          "- Rebuild Linux: " + (.rebuildCountByKernel.linux | tostring) + "\n" +
> +          "- Rebuild Darwin: " + (.rebuildCountByKernel.darwin | tostring)
> +          ' <comparison/changed-paths.json)"
> +          gh pr comment "$NUMBER" --edit-last --body "$body" || gh pr comment "$NUMBER" --body "$body"

How is "last" selected? If `nixpkgs-review` posts an update via the api, would that count as the last comment?
