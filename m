From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexapdf: init at 1.0.2
Date: Wed, 07 Aug 2024 08:00:51 +0000
Message-ID: <313917.rc1706563043@nixpkgs.nixlore.dev>
In-Reply-To: <313917.rc1611248079@nixpkgs.nixlore.dev>
References: <313917@nixpkgs.nixlore.dev> <313917.rc1611248079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313917#discussion_r1706563043
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexapdf/package.nix b/pkgs/by-name/he/hexapdf/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  passthru.updateScript = bundlerUpdateScript "hexapdf";
> +
> +  meta = with lib; {
> +    description = "Versatile PDF creation and manipulation library";
> +    homepage = "https://hexapdf.gettalong.org/";
> +    changelog = "https://github.com/gettalong/hexapdf/blob/master/CHANGELOG.md";
> +    license = licenses.agpl3Only;

The Gem contains [1](https://github.com/gettalong/hexapdf/blob/e784ea875a60e04512bcbb28fd99c79044ad9941/hexapdf.gemspec#L33)

```ruby
s.licenses = ['AGPL-3.0', 'Nonstandard']
```

so without overseeing possible consequences, I'd propose 

```nix
license = with licenses; [ agpl3Only unfree ];
