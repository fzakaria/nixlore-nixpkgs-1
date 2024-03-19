From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canonicalize-jar: fix and refactor
Date: Tue, 19 Mar 2024 01:16:06 +0000
Message-ID: <278322.rc1529550643@nixpkgs.nixlore.dev>
In-Reply-To: <278322.patch.baecaa24316f@nixpkgs.nixlore.dev>
References: <278322@nixpkgs.nixlore.dev> <278322.patch.baecaa24316f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278322#discussion_r1529550643
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/java/canonicalize-jar.sh b/pkgs/build-support/java/canonicalize-jar.sh
> @@ -1,29 +1,22 @@
> [...]
> +    find . -exec touch -t 198001010000.00 {} +
>      # -q|--quiet, -r|--recurse-paths
>      # -o|--latest-time: canonicalizes overall archive mtime
>      # -X|--no-extra: don't store platform-specific extra file attribute fields
> -    @zip@ -qroX "$outer/tmp-out.jar" . 2> /dev/null
> -    popd 2>/dev/null
> +    @zip@ -qroX "$input" .
> +    popd >/dev/null

was this an intentional change?
