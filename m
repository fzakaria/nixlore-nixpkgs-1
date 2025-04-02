From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Wed, 02 Apr 2025 08:39:07 +0000
Message-ID: <395109.rc2024352148@nixpkgs.nixlore.dev>
In-Reply-To: <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.patch.2d41bd05c2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2024352148
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -5,19 +5,29 @@
> [...]
>  
>    src = fetchFromSourcehut {
>      owner = "~xaos";
>      repo = "cnsprcy";
> -    rev = "v0.2.0";
> -    hash = "sha256-f+DauSU4bT3EljY8/ig7jLnUgyDPEo2NSBQcPN0iKx0=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OBNl2ZZi1jmJjJvzCwaIN9DSYjGaEo0g4o7/vVOF5aQ=";

This will point to the branch which has the binary crate (thanks @supinie for figuring this one out):

```suggestion
    rev = "cnspr/v${finalAttrs.version}";
    hash = "sha256-XK7eNO8J/2E5qDVJLDKHB/8kn/qSyVIr1OW63PNBT5k=";
```
