From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss-plugin-markasread: init at 2022-07-05
Date: Tue, 15 Jul 2025 22:38:47 +0000
Message-ID: <425189.rc2208842569@nixpkgs.nixlore.dev>
In-Reply-To: <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
References: <425189@nixpkgs.nixlore.dev> <425189.patch.354a649b1d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425189#discussion_r2208842569
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix b/pkgs/by-name/tt/tt-rss-plugin-markasread/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Elv1zz";
> +    repo = "ttrss_plugin-markasread";
> +    tag = finalAttrs.version;
> +    hash = "sha256-IDCwlxWIchfIq4KmpCF6plFuM+BNQtDS0s8fkwwNqCQ=";
> +  };
> +

```suggestion

  patches = [
    (fetchpatch {
      url = "https://github.com/Elv1zz/ttrss_plugin-markasread/pull/8.patch";
      hash = "sha256-nOyjmiSB5jyfTtTK9ZsLJQwaY4Fvet9lFUD0TD1Ptk8=";
    })
  ];
  
```

Otherwise we get 404 errors as the plugin files are accessible under `/plugins.local/` and not `/plugins/`
