From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tproxy: init at 0.8.1
Date: Sat, 03 Aug 2024 15:18:01 +0000
Message-ID: <297045.rc1702805056@nixpkgs.nixlore.dev>
In-Reply-To: <297045.patch.f1eb2f7892ff@nixpkgs.nixlore.dev>
References: <297045@nixpkgs.nixlore.dev> <297045.patch.f1eb2f7892ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297045#discussion_r1702805056
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tproxy/package.nix b/pkgs/by-name/tp/tproxy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A cli tool to proxy and analyze TCP connections";
> +    homepage = "https://github.com/kevwan/tproxy";
> +    changelog = "https://github.com/kevwan/tproxy/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ DCsunset ];

```suggestion
  meta = {
    description = "A cli tool to proxy and analyze TCP connections";
    homepage = "https://github.com/kevwan/tproxy";
    changelog = "https://github.com/kevwan/tproxy/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ DCsunset ];
```

See https://github.com/NixOS/nixpkgs/issues/208242
