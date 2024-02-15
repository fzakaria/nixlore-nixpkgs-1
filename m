From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos-lsp: init at 0.1.12
Date: Thu, 15 Feb 2024 12:50:15 +0000
Message-ID: <289022.rc1490961891@nixpkgs.nixlore.dev>
In-Reply-To: <289022.patch.cba91a90cc09@nixpkgs.nixlore.dev>
References: <289022@nixpkgs.nixlore.dev> <289022.patch.cba91a90cc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289022#discussion_r1490961891
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typos-lsp/package.nix b/pkgs/by-name/ty/typos-lsp/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "typos-lsp";
> +  version = "0.1.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "tekumara";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
This is recommended to avoid (unlikely but) eventual tag-branch confusion.
