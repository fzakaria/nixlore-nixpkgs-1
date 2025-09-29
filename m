From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandsifter: init at 1.0.0-unstable-2024-12-13
Date: Mon, 29 Sep 2025 21:06:27 +0000
Message-ID: <412335.rc2389274933@nixpkgs.nixlore.dev>
In-Reply-To: <412335.patch.4289fea85ec9@nixpkgs.nixlore.dev>
References: <412335@nixpkgs.nixlore.dev> <412335.patch.4289fea85ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412335#discussion_r2389274933
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sandsifter/package.nix b/pkgs/by-name/sa/sandsifter/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    install -Dm755 sifter.py $out/opt/sandsifter/bin/sifter.py
> +    install -Dm755 summarize.py $out/opt/sandsifter/bin/summarize.py
> +    ln -s $out/opt/sandsifter/bin/injector $out/bin/injector
> +    substituteInPlace $out/opt/sandsifter/bin/sifter.py \
> +      --replace-fail "#!/usr/bin/python3" "#!${pythonEnv}/bin/python3" \
> +      --replace-fail 'INJECTOR = "./injector"' "INJECTOR = \"$out/bin/injector\""
> +    substituteInPlace $out/opt/sandsifter/bin/summarize.py \
> +      --replace-fail "#!/usr/bin/python3" "#!${pythonEnv}/bin/python3"

```suggestion
      --replace-fail "#!/usr/bin/python3" "#!${lib.getExe pythonEnv}" \
      --replace-fail 'INJECTOR = "./injector"' "INJECTOR = \"$out/bin/injector\""
    substituteInPlace $out/opt/sandsifter/bin/summarize.py \
      --replace-fail "#!/usr/bin/python3" "#!${lib.getExe pythonEnv}"
```
