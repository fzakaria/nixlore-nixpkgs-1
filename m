From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Mon, 13 May 2024 08:25:00 +0000
Message-ID: <308431.rc1598071344@nixpkgs.nixlore.dev>
In-Reply-To: <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1598071344
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  fixupPhase = ''
> +    makeWrapper "${python3Packages.python.interpreter}" "$out/bin/eyewitness" \
> +      --set PYTHONPATH "$PYTHONPATH" \
> +      --add-flags "$out/share/eyewitness/Python/EyeWitness.py"
> +  '';
> +
> +  meta = with lib; {
> +    description = "EyeWitness is designed to take screenshots of websites, provide some server header info, and identify default credentials if possible";

```suggestion
    description = "Take screenshots of websites, provide some server header info, and identify default credentials if possible";
```

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#description-var-meta-description

Please also shorten the description if possible.
