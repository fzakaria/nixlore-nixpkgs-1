From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.htmllistparse: init at 0.6.1
Date: Wed, 08 Nov 2023 15:14:24 +0000
Message-ID: <266267.rc1386783232@nixpkgs.nixlore.dev>
In-Reply-To: <266267.rc1386766789@nixpkgs.nixlore.dev>
References: <266267@nixpkgs.nixlore.dev> <266267.rc1386766789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266267#discussion_r1386783232
X-GitHub-Login: hexchen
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

Well, technically it does. The executable is rehttpfs, which is a separate tool from the python library packaged with the library. I do not understand why the maintainer did that, but it doesn't make much sense to explicitly name it as the mainProgram when this package is used primarily as a library.
