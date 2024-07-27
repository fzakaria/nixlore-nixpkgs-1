From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Sat, 27 Jul 2024 02:14:11 +0000
Message-ID: <330066.rc1693727548@nixpkgs.nixlore.dev>
In-Reply-To: <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693727548
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,98 @@
> [...]
> +                failedFiles+=("$dest")
> +              fi
> +            fi
> +          done < <(git diff -z --name-status ${{ env.baseRev }} -- '*.nix')
> +
> +          if (( "${#failedFiles[@]}" > 0 )); then
> +            echo "Some new/changed Nix files don't pass nixf-tidy."
> +            echo "See 'Files changed' of this PR for reported errors."

```suggestion
            echo "See ${{ github.event.pull_request.html_url }}/files for reported errors."
```

Haven't tested this, but it should work and be more convenient
