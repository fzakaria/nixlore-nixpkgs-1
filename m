From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] speedify: 16.7.0-12928 -> 17.3.0-12956, add updateScript
Date: Thu, 10 Dec 2026 21:23:47 +0000
Message-ID: <599033.rc4879436088@nixpkgs.nixlore.dev>
In-Reply-To: <599033.patch.c608ece7af27@nixpkgs.nixlore.dev>
References: <599033@nixpkgs.nixlore.dev> <599033.patch.c608ece7af27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599033#discussion_r4879436088
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210212347.AGu5Pq-SVOveNvXaNKLoZpRZdgyy2DSP7kQBnJszcus@z>

> diff --git a/pkgs/by-name/sp/speedify/update.sh b/pkgs/by-name/sp/speedify/update.sh
> @@ -0,0 +1,28 @@
> [...]
> +)
> +
> +if [[ -z ${version:-} ]]; then
> +  echo "could not find a speedify version in $index" >&2
> +  exit 1
> +fi
> +
> +hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$sha256")

```suggestion
hash=$(nix-hash --to-sri --type sha256 "$sha256")
```
