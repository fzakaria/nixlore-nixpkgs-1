From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eth-typing: 4.0.0 -> 5.0.1
Date: Sun, 01 Dec 2024 05:23:17 +0000
Message-ID: <360667.rc1864740989@nixpkgs.nixlore.dev>
In-Reply-To: <360667.patch.2a78dcfd9c29@nixpkgs.nixlore.dev>
References: <360667@nixpkgs.nixlore.dev> <360667.patch.2a78dcfd9c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360667#discussion_r1864740989
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-typing/default.nix b/pkgs/development/python-modules/eth-typing/default.nix
> @@ -18,20 +19,22 @@ buildPythonPackage rec {
> [...]
>  
>    meta = with lib; {
>      description = "Common type annotations for Ethereum Python packages";
>      homepage = "https://github.com/ethereum/eth-typing";
>      changelog = "https://github.com/ethereum/eth-typing/blob/v${version}/docs/release_notes.rst";
>      license = licenses.mit;
> -    maintainers = [ ];
> +    maintainers = [ siraben ];

```suggestion
    maintainers = with maintainers; [ siraben ];
```
This breaks evaluation
