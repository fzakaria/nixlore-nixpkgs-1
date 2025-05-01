From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 14:53:17 +0000
Message-ID: <402086.rc2070367571@nixpkgs.nixlore.dev>
In-Reply-To: <402086.patch.90da7eb1bc0c@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.patch.90da7eb1bc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2070367571
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    cp ./pkl-cli/build/executable/jpkl "$out/bin/pkl.jar"
> +    chmod 755 "$out/bin/pkl.jar"
> +
> +    makeWrapper "$out/bin/pkl.jar" "$out/bin/pkl" \
> +      --prefix PATH : "${lib.getBin jdk}/bin"

```suggestion
    mkdir -p "$out/bin" "$out/opt/pkl"
    cp ./pkl-cli/build/executable/jpkl "$out/opt/pkl/jpkl.jar"

    makeWrapper ${lib.getExe jdk} $out/bin/pkl --add-flags "-jar $out/opt/pkl/jpkl.jar"
```
