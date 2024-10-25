From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-sessionizer: 0.4.3 -> 0.4.4
Date: Fri, 25 Oct 2024 10:43:56 +0000
Message-ID: <351112.rc1816460417@nixpkgs.nixlore.dev>
In-Reply-To: <351112.patch.2b5e0949dec7@nixpkgs.nixlore.dev>
References: <351112@nixpkgs.nixlore.dev> <351112.patch.2b5e0949dec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351112#discussion_r1816460417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -35,9 +36,16 @@ rustPlatform.buildRustPackage {
>    # Needed to get openssl-sys to use pkg-config.
>    OPENSSL_NO_VENDOR = 1;
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
>    buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
>  
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
important for cross
