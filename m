From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] style50: init at 2.10.4
Date: Mon, 09 Jun 2025 13:24:52 +0000
Message-ID: <412428.rc2135718610@nixpkgs.nixlore.dev>
In-Reply-To: <412428.patch.4512fb86b894@nixpkgs.nixlore.dev>
References: <412428@nixpkgs.nixlore.dev> <412428.patch.4512fb86b894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412428#discussion_r2135718610
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/style50/package.nix b/pkgs/by-name/st/style50/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  pythonRemoveDeps = [
> +    "clang-format"
> +  ];
> +
> +  pythonImportsCheck = [ "style50" ];
> +

```suggestion

  preFixup = ''
    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [
      libclang # clang-format
    ]})
  '';

```

https://github.com/cs50/style50/blob/5085f740cbad3dc7fcb0d61011ddab0d7981f9b7/style50/languages.py#L18

`clang-format` executable in libclang is used. libclang is not used as a module.
