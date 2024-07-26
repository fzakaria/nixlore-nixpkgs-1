From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Fri, 26 Jul 2024 23:23:50 +0000
Message-ID: <330066.rc1693686768@nixpkgs.nixlore.dev>
In-Reply-To: <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693686768
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,97 @@
> [...]
> +                continue
> +            esac
> +
> +            if [[ -n "$source" ]] && [[ "$(nixf-tidy --variable-lookup < ${{ env.base }}/"$source")" != '[]' ]] 2>/dev/null; then
> +              echo "Ignoring file $file because it doesn't pass nixf-tidy in the base commit"
> +              echo # insert blank line
> +            else
> +              nixf_report="$(nixf-tidy --variable-lookup < "$source")"

```suggestion
              nixf_report="$(nixf-tidy --variable-lookup < "$dest")"
```
Otherwise in case of a file being moved, it would check the old location!
