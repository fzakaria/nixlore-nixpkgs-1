From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: replace API calls from bash with github-script
Date: Sat, 31 May 2025 13:43:15 +0000
Message-ID: <412659.rc2117864729@nixpkgs.nixlore.dev>
In-Reply-To: <412659.rc2117850817@nixpkgs.nixlore.dev>
References: <412659@nixpkgs.nixlore.dev> <412659.rc2117850817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412659#discussion_r2117864729
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -173,7 +173,12 @@ runCommand "compare"
>        } >> $out/step-summary.md
>      fi
> 
> -    jq -r -f ${./generate-step-summary.jq} < ${changed-paths} >> $out/step-summary.md
> +    {
> +      echo
> +      echo "# Packages"
> +      echo

Yeah, no worries. ✅ plus comments is my style.
