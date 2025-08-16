From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 16 Aug 2025 10:26:36 +0000
Message-ID: <425219.rc2280348798@nixpkgs.nixlore.dev>
In-Reply-To: <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.patch.fcaf5bdf1623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2280348798
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/update.sh b/pkgs/games/anki/update.sh
> @@ -0,0 +1,80 @@
> [...]
> +    fi
> +  fi
> +}
> +
> +trap cleanup EXIT
> +
> +scriptDir="$(cd "${BASH_SOURCE[0]%/*}" && pwd)"
> +cd "$scriptDir"

You can simply use `dirname`: 

```suggestion
scriptDir="$(dirname "${BASH_SOURCE[0]}")"
```

Also, I don't think you need to cd to `scriptDir` since we're writing in `TMPDIR` and to files, directly, but this is just a nit.
