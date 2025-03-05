From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 04:42:52 +0000
Message-ID: <386368.rc1980679670@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980679670
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,191 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [
> +    lzcunt
> +    phip1611
> +    programmerlexi
> +  ];
> +
> +  options.boot.loader.limine = {
> +    enable = lib.mkEnableOption "Whether to enable the Limine bootloader.";

```suggestion
    enable = lib.mkEnableOption "Limine bootloader";
```

Without this patch:

![image](https://github.com/user-attachments/assets/bdd23b50-50e4-4751-a252-43682522fa2e)

Also I would recommend building NixOS manual and checking the options.html in `$out/share/doc/`.

```bash
nix build .#htmlDocs.nixosManual.x86_64-linux --print-out-paths
```
