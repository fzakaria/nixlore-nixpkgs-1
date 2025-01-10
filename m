From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-source: copy node_headers.tar to new 'header' output
Date: Fri, 10 Jan 2025 20:39:05 +0000
Message-ID: <371189.rc1911305453@nixpkgs.nixlore.dev>
In-Reply-To: <371189.patch.e045b360f351@nixpkgs.nixlore.dev>
References: <371189@nixpkgs.nixlore.dev> <371189.patch.e045b360f351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371189#discussion_r1911305453
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -247,6 +254,12 @@ in
>      mkdir -p $libExecPath
>      unzip -d $libExecPath out/Release/dist.zip
>  
> +    # Create reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
> +    tar --sort=name \
> +      --mtime="@$SOURCE_DATE_EPOCH" \
> +      --owner=0 --group=0 --numeric-owner \
> +      -czf $headers -C out/Release/gen node_headers

```suggestion
      -cf "$headers" --gzip --directory="out/Release/gen" node_headers
```

or even 

```suggestion
      --create --file="$headers" --gzip --directory="out/Release/gen" node_headers
```

Long forms are usually easier to read and understand and as such preferred.

Not blocking, just something to keep in mind in the future :)
