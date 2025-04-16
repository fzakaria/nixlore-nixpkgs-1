From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: reformat nix code blocks using `nixfmt-rfc-style`
Date: Wed, 16 Apr 2025 14:06:36 +0000
Message-ID: <397142.rc2047019754@nixpkgs.nixlore.dev>
In-Reply-To: <397142.rc2041134463@nixpkgs.nixlore.dev>
References: <397142@nixpkgs.nixlore.dev> <397142.rc2041134463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397142#discussion_r2047019754
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/tests/check-nix-code-blocks.nix b/doc/tests/check-nix-code-blocks.nix
> @@ -0,0 +1,27 @@
> [...]
> +      markdown-code-runner
> +      nixfmt-rfc-style
> +    ];
> +  }
> +  ''
> +    set +e
> +
> +    mdcr --check --config ${./mdcr-config.toml} ${./..}

Hi, in my case

If, instead of running the mdcr command in the concerned test, I do:
```
echo ${toString ./..} >> $out
echo ${./..} >> $out
```
I got this result:
```
cat result
/home/adfaure/Code/nixpkgs/doc
/nix/store/1rm3gjvqf38lf6h8415ndh6cqglsdc33-doc
```
The first one doesn't exist during the test `/home/adfaure/Code/nixpkgs/doc: cannot open /home/adfaure/Code/nixpkgs/doc' (No such file or directory)`

@drupol you don't get any error because `mdcr` returns 0 if the provided `<PATH>` attribute doesn't exist.
```
$ mdcr --check --config doc/tests/mdcr-config.toml /home/doest-exist
$ echo $? 
> 0
```
