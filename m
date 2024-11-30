From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: add markdown of added, removed and changed
Date: Sat, 30 Nov 2024 10:34:28 +0000
Message-ID: <360339.rc1864211035@nixpkgs.nixlore.dev>
In-Reply-To: <360339.patch.8b7ed6e105f3@nixpkgs.nixlore.dev>
References: <360339@nixpkgs.nixlore.dev> <360339.patch.8b7ed6e105f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360339#discussion_r1864211035
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -261,6 +261,12 @@ let
> [...]
>            > $out/changed-paths.json
>  
> +        echo -e "## Added\n" > $out/step-summary.md
> +        jq -r '.attrdiff.added[]' $out/changed-paths.json >> $out/step-summary.md
> +        echo -e "\n## Removed\n" >> $out/step-summary.md
> +        jq -r '.attrdiff.removed[]' $out/changed-paths.json >> $out/step-summary.md
> +        echo -e "\n## Changed\n" >> $out/step-summary.md
> +        jq -r '.attrdiff.changed[]' $out/changed-paths.json >> $out/step-summary.md

What do you think of this?
```suggestion
        jq -r '
        "## Added\n" + (.attrdiff.added | map("- \(. )") | join("\n")) + "\n" +
        "## Removed\n" + (.attrdiff.removed | map("- \(. )") | join("\n")) + "\n" +
        "## Changed\n" + (.attrdiff.changed | map("- \(. )") | join("\n"))
        ' < $out/changed-paths.json > $out/step-summary.md
```
