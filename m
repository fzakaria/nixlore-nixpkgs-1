From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] byobu: 5.133 -> 6.12
Date: Thu, 22 Feb 2024 19:31:55 +0000
Message-ID: <290328.rc1499816803@nixpkgs.nixlore.dev>
In-Reply-To: <290328.patch.38a30e160df3@nixpkgs.nixlore.dev>
References: <290328@nixpkgs.nixlore.dev> <290328.patch.38a30e160df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290328#discussion_r1499816803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    for file in $out/bin/byobu*; do
> +      # We don't use the usual "-wrapped" suffix because arg0 within the shebang
> +      # scripts points to the filename and byobu matches against this to know
> +      # which backend to start with
> +      bname="$(basename $file)"
> +      mv "$file" "$out/bin/.$bname"
> +      makeWrapper "$out/bin/.$bname" "$out/bin/$bname" --argv0 $bname \
> +        --set BYOBU_PATH ${lib.escapeShellArg (lib.makeBinPath [ vim bc ])} \

```suggestion
        --set BYOBU_PATH ${lib.makeBinPath [ vim bc ]} \
```
we don't need to escape that
