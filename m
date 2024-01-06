From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] removeReferencesTo: handle empty "${regions[@]}"
Date: Sat, 06 Jan 2024 02:32:18 +0000
Message-ID: <279055.rc1443567781@nixpkgs.nixlore.dev>
In-Reply-To: <279055.patch.19634b31d6c0@nixpkgs.nixlore.dev>
References: <279055@nixpkgs.nixlore.dev> <279055.patch.19634b31d6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279055#discussion_r1443567781
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/remove-references-to/remove-references-to.sh b/pkgs/build-support/remove-references-to/remove-references-to.sh
> @@ -26,7 +26,16 @@ for i in "$@"; do
> [...]
>  done
>  
> +if [[ "${#regions[@]}" -eq 0 ]] ; then
> +    if (( "${NIX_DEBUG:-0}" >= 1 )); then
> +        echo "removeReferencesTo: no references found" >&2
> +    fi
> +    exit 0
> +fi

Aj, I misunderstood this. These are not the references, these the regular files from `$@`. I'll update the message and maybe make it `exit 1`
