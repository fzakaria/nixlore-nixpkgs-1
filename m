From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stork: fix build
Date: Sat, 03 May 2025 02:49:14 +0000
Message-ID: <403466.rc2072295456@nixpkgs.nixlore.dev>
In-Reply-To: <403466.patch.b7106a66b92e@nixpkgs.nixlore.dev>
References: <403466@nixpkgs.nixlore.dev> <403466.patch.b7106a66b92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403466#discussion_r2072295456
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stork/default.nix b/pkgs/applications/misc/stork/default.nix
> @@ -31,11 +36,13 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
>  
> -  meta = with lib; {
> +  nativeCheckInputs = [ versionCheckHook ];

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
