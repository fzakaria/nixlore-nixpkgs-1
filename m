From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numbat: init at 1.6.3
Date: Sun, 29 Oct 2023 22:00:53 +0000
Message-ID: <264241.rc1375520297@nixpkgs.nixlore.dev>
In-Reply-To: <264241.patch.53da5fe99640@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev> <264241.patch.53da5fe99640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241#discussion_r1375520297
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +      with first class support for physical dimensions and units
> +    '';
> +    homepage = "https://numbat.dev";
> +    changelog = "https://https://github.com/sharkdp/numbat/releases/tag/v${version}";
> +    license = with licenses; [ asl20 /* or */ mit ];
> +    mainProgram = "numbat";
> +    maintainers = with maintainers; [ giomf ];
> +    platforms = platforms.linux;

I belive the convention is that `platform` should be set to what upstream specifies, or what we think is possible if nothing is specified. In this case, this program can probably run on a lot more that just `linux`. `rustPlatform` sets a default set of architectures which matches what rust can compile to, so I think this field can just be dropped in this case.

```suggestion
```
