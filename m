From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: refactor sha256 = "sha256-*" to hash = "sha256-*"
Date: Fri, 04 Jul 2025 08:38:38 +0000
Message-ID: <422131.rc2184744703@nixpkgs.nixlore.dev>
In-Reply-To: <422131.rc2184499530@nixpkgs.nixlore.dev>
References: <422131@nixpkgs.nixlore.dev> <422131.rc2184499530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422131#discussion_r2184744703
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_0verkill/package.nix b/pkgs/by-name/_0/_0verkill/package.nix
> @@ -16,7 +16,7 @@ gccStdenv.mkDerivation {
>      owner = "hackndev";
>      repo = "0verkill";
>      rev = "522f11a3e40670bbf85e0fada285141448167968";
> -    sha256 = "WO7PN192HhcDl6iHIbVbH7MVMi1Tl2KyQbDa9DWRO6M=";
> +    hash = "sha256-WO7PN192HhcDl6iHIbVbH7MVMi1Tl2KyQbDa9DWRO6M=";

No, it's correct, just someone stripped `sha256-` and it works.

```
=> nix hash convert --to sri --hash-algo sha256 WO7PN192HhcDl6iHIbVbH7MVMi1Tl2KyQbDa9DWRO6M=
sha256-WO7PN192HhcDl6iHIbVbH7MVMi1Tl2KyQbDa9DWRO6M=
```
