From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optolith: init at 1.5.2
Date: Thu, 10 Jul 2025 01:12:08 +0000
Message-ID: <423788.rc2196291103@nixpkgs.nixlore.dev>
In-Reply-To: <423788.patch.8c4fb4cd2ec1@nixpkgs.nixlore.dev>
References: <423788@nixpkgs.nixlore.dev> <423788.patch.8c4fb4cd2ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423788#discussion_r2196291103
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optolith/package.nix b/pkgs/by-name/op/optolith/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    downloadPage = "https://www.ulisses-ebooks.de/product/220253";
> +    mainProgram = "optolith";
> +    # the program itself is MPLv2, but the bundled content yaml files are proprietary
> +    license = licenses.unfree;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ valodim ];
> +  };

```suggestion
  meta = {
    description = "Character generator for The Dark Eye 5th Edition";
    homepage = "https://github.com/elyukai/optolith-client";
    downloadPage = "https://www.ulisses-ebooks.de/product/220253";
    mainProgram = "optolith";
    # the program itself is MPLv2, but the bundled content yaml files are proprietary
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ valodim ];
  };
```
