From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Sat, 31 Aug 2024 23:36:01 +0000
Message-ID: <338470.rc1739934277@nixpkgs.nixlore.dev>
In-Reply-To: <338470.patch.0ffaf9bfca26@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.patch.0ffaf9bfca26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1739934277
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "bolt-launcher";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "AdamCake";
> +    repo = "bolt";
> +    rev = "${version}";

```suggestion
    rev = version;
```

or if you choose the `finalAttrs` route

```suggestion
    rev = finalAttrs.version;
```
