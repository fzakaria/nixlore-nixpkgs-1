From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hellmaker: init 0-unstable-2023-03-18
Date: Sat, 25 May 2024 14:12:14 +0000
Message-ID: <314583.rc1614694185@nixpkgs.nixlore.dev>
In-Reply-To: <314583.patch.c5916c86e95a@nixpkgs.nixlore.dev>
References: <314583@nixpkgs.nixlore.dev> <314583.patch.c5916c86e95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314583#discussion_r1614694185
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hellmaker/package.nix b/pkgs/by-name/he/hellmaker/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/{bin,share/hellmaker}
> +    cp -R * $out/share/hellmaker
> +    makeWrapper ${python3.interpreter} $out/bin/hellmaker \
> +      --set PYTHONPATH "$PYTHONPATH:$out/share/hellmaker/hellMaker.py" \
> +      --add-flags "$out/share/hellmaker/hellMaker.py"
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Avoid nested `with`.
