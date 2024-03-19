From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_haskellPackages.smtp-mail:_Use_crypton-connecti?= =?utf-8?q?on_instead_of_unmainta=E2=80=A6?=
Date: Tue, 19 Mar 2024 09:11:56 +0000
Message-ID: <297123.rc1529987590@nixpkgs.nixlore.dev>
In-Reply-To: <297123.patch.56761d4a8c24@nixpkgs.nixlore.dev>
References: <297123@nixpkgs.nixlore.dev> <297123.patch.56761d4a8c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297123#discussion_r1529987590
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2948,4 +2948,10 @@ self: super: {
>      #   repa-query, repa-scalar, repa-store, repa-stream
>    ;
>  
> +  # https://github.com/jhickner/smtp-mail/pull/41 Use crypton-connection instead of connection
> +  smtp-mail = appendPatch (pkgs.fetchpatch {
> +    url = "https://github.com/jhickner/smtp-mail/commit/4c724c80814ab1da7c37256a6c10e04c88b9af95.patch";

```suggestion
    name = "smtp-mail-crypton-connection.patch";
    url = "https://github.com/jhickner/smtp-mail/commit/4c724c80814ab1da7c37256a6c10e04c88b9af95.patch";
```
