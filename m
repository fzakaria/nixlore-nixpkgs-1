From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: fix frontend build on darwin
Date: Sat, 27 Jan 2024 20:52:58 +0000
Message-ID: <278377.rc1468641529@nixpkgs.nixlore.dev>
In-Reply-To: <278377.patch.2ba9de053a21@nixpkgs.nixlore.dev>
References: <278377@nixpkgs.nixlore.dev> <278377.patch.2ba9de053a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278377#discussion_r1468641529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -63,6 +65,9 @@ let
>  
>      buildInputs = [
>        pango
> +      giflib
> +    ] ++ lib.optionals stdenv.isDarwin [

```suggestion
    ] ++ lib.optionals stdenv.isDarwin [
      giflib
```
couldn't reproduce the failure on linux
