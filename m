From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: init at 2023_11_10
Date: Sun, 05 Nov 2023 17:00:14 +0000
Message-ID: <265409.rc1382610211@nixpkgs.nixlore.dev>
In-Reply-To: <265409.r1714020579@nixpkgs.nixlore.dev>
References: <265409@nixpkgs.nixlore.dev> <265409.r1714020579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265409#discussion_r1382610211
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/passt/default.nix b/pkgs/os-specific/linux/passt/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cp passt pasta qrap $out/bin/
> +    cp passt.1 pasta.1 qrap.1 $out/share/man/man1/
> +  '' + (lib.optionalString (stdenv.targetPlatform == "x86_64") ''
> +    cp passt.avx2 pasta.avx2 $out/bin/
> +  '');
> +  meta = with lib; {
> +    homepage = "https://passt.top/passt/about/";
> +    description = ''

```suggestion
    description = "Translation layer between a Layer-2 network interface and native Layer-4 sockets";
    longDescription = ''
```
