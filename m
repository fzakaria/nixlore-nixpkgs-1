From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Fri, 08 Dec 2023 21:09:36 +0000
Message-ID: <271496.rc1421028873@nixpkgs.nixlore.dev>
In-Reply-To: <271496.patch.f7feb162fcaa@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.patch.f7feb162fcaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1421028873
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +, libsoup
> +, makeWrapper
> +, pango
> +, stdenv
> +, webkitgtk
> +}:
> +
> +stdenv.mkDerivation rec {

It doesn't seem like this uses the C toolchain, since we're downloading precompiled. Maybe this would work as well?

```suggestion
, stdenvNoCC
, webkitgtk
}:

stdenvNoCC.mkDerivation rec {
```
