From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:36:42 +0000
Message-ID: <320328.rc1658358611@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.e81b90e629d9@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.e81b90e629d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658358611
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/default.nix b/pkgs/applications/misc/snowsql/default.nix
> @@ -1,49 +1,20 @@
> [...]
> -    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [andehen];
> +    platforms = ["x86_64-linux" "x86_64-darwin" "aarch64-darwin"];
>      mainProgram = "snowsql";
>    };
> -}
> +in
> +  if stdenv.isDarwin

```suggestion
  if stdenvNoCC.isDarwin
```
