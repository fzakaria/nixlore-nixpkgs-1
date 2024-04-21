From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] swhkd: init at unstable-2023-10-16
Date: Sun, 21 Apr 2024 21:34:15 +0000
Message-ID: <276788.rc1573924599@nixpkgs.nixlore.dev>
In-Reply-To: <276788.patch.5ea522dc0c2d@nixpkgs.nixlore.dev>
References: <276788@nixpkgs.nixlore.dev> <276788.patch.5ea522dc0c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276788#discussion_r1573924599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "swhkd";
> +    rev = "30f25b5bf99df5f16d91b51a7bd397c1de075085";
> +    hash = "sha256-K05v2xw7G/ZJsf62g696TOSZHMAOWf24sT9JcvvBNx0=";
> +  };
> +  cargoHash = "sha256-mHLrjNVgB5Fxo1Iv4VuHd7ZWQBIiCQK7A+BOfrYdR54=";
> +  buildInputs = with pkgs; [ systemd ];
> +  nativeBuildInputs = with pkgs; [ pkg-config ];
> +  meta = {

```suggestion
  version = "unstable-2023-10-16";

  src = fetchFromGitHub {
    owner = "waycrate";
    repo = "swhkd";
    rev = "30f25b5bf99df5f16d91b51a7bd397c1de075085";
    hash = "sha256-K05v2xw7G/ZJsf62g696TOSZHMAOWf24sT9JcvvBNx0=";
  };

  cargoHash = "sha256-mHLrjNVgB5Fxo1Iv4VuHd7ZWQBIiCQK7A+BOfrYdR54=";

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ systemd ];
  
  meta = {
```
