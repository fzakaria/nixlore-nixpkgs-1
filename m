From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Thu, 14 Dec 2023 09:35:25 +0000
Message-ID: <273438.rc1426467843@nixpkgs.nixlore.dev>
In-Reply-To: <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1426467843
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,24 +2,56 @@
> [...]
> +    #
> +    # - https://github.com/pdfcpu/pdfcpu/issues/751
> +    # - https://github.com/pdfcpu/pdfcpu/pull/752
> +    #
> +    # The trick used here is to write that information into files in `src`'s
> +    # `$out`, and then read them into the `ldflags`. We also delete the `.git`
> +    # directories in `src`'s $out afterwards, imitating what's done if
> +    # `leaveDotGit = false;`

Thinking about it again, maybe it'd be nice to append:

```suggestion
    # `leaveDotGit = false;`. See also:
    # https://github.com/NixOS/nixpkgs/issues/8567
```
