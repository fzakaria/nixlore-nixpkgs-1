From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Mon, 14 Jul 2025 21:10:48 +0000
Message-ID: <420575.rc2205838014@nixpkgs.nixlore.dev>
In-Reply-To: <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.patch.394dc3fbd8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2205838014
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -714,6 +716,15 @@ let
>        cmakeFlags ? [ ],
>        mesonFlags ? [ ],
>  
> +      preserveMetaFields ? [

Do we really need this to be customizable? Wouldn't it be better for the meta files to be consistent?
By allowing arbitrary fields to be added, we create arbitrary future problems. `meta` being a controlled attrset helps, but a poorly thought out addition to `meta` could still cause compatibility trouble when we end up having to fix things up later.
