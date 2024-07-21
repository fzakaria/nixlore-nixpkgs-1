From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppfetch: init at 0.6.0
Date: Sun, 21 Jul 2024 07:13:25 +0000
Message-ID: <328764.rc1685666151@nixpkgs.nixlore.dev>
In-Reply-To: <328764.r2190255503@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev> <328764.r2190255503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764#discussion_r1685666151
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ppfetch/default.nix b/pkgs/tools/misc/ppfetch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm755 -t $out/bin ppfetch
> +  '';
> +
> +  meta = with lib; {
> +    description = " A colorful and prideful system info tool written in POSIX sh ";

According to section ["Meta attributes" in pkgs/README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
`meta.description` should not start with a definite or indefinite article.
The implementation language seem less relevant to me.
If you believe there is more information about the utility that should be available in  Nix please consider adding `meta.longDescription`
```suggestion
    description = "Colorful and prideful system info tool";
```
