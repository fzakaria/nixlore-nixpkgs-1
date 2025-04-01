From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Tue, 01 Apr 2025 16:38:06 +0000
Message-ID: <395113.rc2023208062@nixpkgs.nixlore.dev>
In-Reply-To: <395113.patch.78e899234534@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.patch.78e899234534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2023208062
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -134,6 +144,18 @@ runCommand "compare"
> 
>      jq -r -f ${./generate-step-summary.jq} < ${changed-paths} > $out/step-summary.md
> 
> +    python3 ${./cmp-stats.py} >> $out/step-summary.md

```suggestion
    {
      echo "# Performance comparison"
      echo
      echo "This compares the performance numbers gathered running such-and-such process on such-and-such revisions"
    } >> $out/step-summary.md
    python3 ${./cmp-stats.py} >> $out/step-summary.md
```
