From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.htmllistparse: init at 0.6.1
Date: Wed, 08 Nov 2023 15:03:00 +0000
Message-ID: <266267.rc1386766789@nixpkgs.nixlore.dev>
In-Reply-To: <266267.patch.d0ca316cd522@nixpkgs.nixlore.dev>
References: <266267@nixpkgs.nixlore.dev> <266267.patch.d0ca316cd522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266267#discussion_r1386766789
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmllistparse/default.nix b/pkgs/development/python-modules/htmllistparse/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [ beautifulsoup4 html5lib requests fusepy ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/gumblex/htmllisting-parser";
> +    description = "Python parser for Apache/nginx-style HTML directory listing";
> +    license = [ licenses.mit ] ;
> +    maintainers = with maintainers; [ hexchen ];

```suggestion
    maintainers = with maintainers; [ hexchen ];
    mainProgram = "htmllistparse";
```

The package should list the main program because the old behaviour of assuming the pname and mainProgram is the same is deprecated.
