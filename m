From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Fri, 26 Jul 2024 23:25:29 +0000
Message-ID: <330066.rc1693687418@nixpkgs.nixlore.dev>
In-Reply-To: <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693687418
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,97 @@
> [...]
> +                  def getNote: . as $top|(.range|getRange) + " "+ .sname + ": " +
> +                    (.message|sub("{}" ; ($top.args.[]|tostring)));
> +                  def getNoteNewline: "\n  " + (.|getNote);
> +                  def getMessage: (.|getNote) + (if (.notes|length)>0 then
> +                    (.notes.[]|getNoteNewline) else "" end) + "\n";
> +                  .[]|getMessage
> +                ' | sed 's/^/  /' # indent 2 spaces
> +                failedFiles+=("$file")

```suggestion
                failedFiles+=("$dest")
```

This should also be fixed in https://github.com/NixOS/nixpkgs/blob/eecca18adfeaf293a151a11003f70c8d8b6cb380/.github/workflows/check-nix-format.yml#L79 my mistake
