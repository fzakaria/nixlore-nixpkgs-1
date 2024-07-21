From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oswald: init at 4.103
Date: Sun, 21 Jul 2024 07:04:12 +0000
Message-ID: <328803.rc1685664755@nixpkgs.nixlore.dev>
In-Reply-To: <328803.patch.3c54f600156f@nixpkgs.nixlore.dev>
References: <328803@nixpkgs.nixlore.dev> <328803.patch.3c54f600156f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328803#discussion_r1685664755
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oswald/package.nix b/pkgs/by-name/os/oswald/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    install -Dm444 fonts/ttf/*.ttf -t $out/share/fonts/truetype
> +    install -Dm444 fonts/variable/*.ttf -t $out/share/fonts/variable
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A reworking of the classic gothic typeface style";

ℹ️ According to section ["Meta attributes" in pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
`meta.description` should not start with a definite or indefinite article:
```suggestion
    description = "Reworking of the classic gothic typeface style";
```
