From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Thu, 24 Apr 2025 11:00:12 +0000
Message-ID: <400649.rc2058117460@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2058117460
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/add-flags/add-flags.cmdline b/pkgs/test/make-binary-wrapper/add-flags/add-flags.cmdline
> @@ -1,4 +1,6 @@
>      --append-flags "-foo -bar" \
>      --add-flags "-x -y -z" \
>      --add-flags -abc \
> -    --add-flags "-g *.txt"
> +    --add-flags "-g *.txt" \
> +    --add-flag 'test var here' \
> +    --append-flag 'test var 2 here'

Let's move the `--add-flag` in between the `--add-flags` to test interspersing.

Also, let's change `*.txt` to `*`, since the point of that is to test whether filename expansion is performed and there is more likely going to be *some* file in the current directory than some file *ending in `.txt`*.
