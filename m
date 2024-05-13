From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Mon, 13 May 2024 08:21:39 +0000
Message-ID: <308431.rc1598066568@nixpkgs.nixlore.dev>
In-Reply-To: <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1598066568
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cp -R * $out/share/eyewitness
> +  '';
> +
> +  fixupPhase = ''
> +    makeWrapper "${python3Packages.python.interpreter}" "$out/bin/eyewitness" \
> +      --set PYTHONPATH "$PYTHONPATH" \
> +      --add-flags "$out/share/eyewitness/Python/EyeWitness.py"
> +  '';

```suggestion
  fixupPhase = ''
    runHook preFixup

    makeWrapper "${python3Packages.python.interpreter}" "$out/bin/eyewitness" \
      --set PYTHONPATH "$PYTHONPATH" \
      --add-flags "$out/share/eyewitness/Python/EyeWitness.py"

    runHook postFixup
  '';
```
