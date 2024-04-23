From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/doc-support: Generalize library docs code
Date: Tue, 23 Apr 2024 20:16:13 +0000
Message-ID: <305847.rc1576844456@nixpkgs.nixlore.dev>
In-Reply-To: <305847.patch.a9c3c9e32719@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev> <305847.patch.a9c3c9e32719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847#discussion_r1576844456
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/generate-function-docs.nix b/doc/doc-support/generate-function-docs.nix
> @@ -1,27 +1,31 @@
> [...]
>        name=$1
>        baseName=$2
>        description=$3
> -      # TODO: wrap lib.$name in <literal>, make nixdoc not escape it
> +      # TODO: wrap ${prefix}$name in <literal>, make nixdoc not escape it
>        if [[ -e "../lib/$baseName.nix" ]]; then
> -        nixdoc -c "$name" -d "lib.$name: $description" -l ${locationsJSON} -f "$baseName.nix" > "$out/$name.md"
> +        nixdoc -c "$name" -d "$PREFIXDOT$name: $description" -l ${locationsJSON} -f "$baseName.nix" --prefix "$PREFIX" > "$out/$name.md"

This would require nixdoc to support that feature as you already mentioned. I could take care of that in the next couple of days.
