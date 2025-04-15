From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.python-coinmarketcap: init at 0.6
Date: Tue, 15 Apr 2025 19:05:57 +0000
Message-ID: <398465.rc2045280742@nixpkgs.nixlore.dev>
In-Reply-To: <398465.patch.564c1c2b218f@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev> <398465.patch.564c1c2b218f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465#discussion_r2045280742
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "coinmarketcapapi"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python package to wrap the CoinMarketCap API";
> +    homepage = "https://github.com/rsz44/python-coinmarketcap";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ dolphindalt ];

with lib increase eval time
```suggestion
  meta = {
    description = "Python package to wrap the CoinMarketCap API";
    homepage = "https://github.com/rsz44/python-coinmarketcap";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ dolphindalt ];
```
