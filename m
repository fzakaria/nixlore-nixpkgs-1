From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typst: add `updateScript`, run tests
Date: Fri, 17 May 2024 18:53:28 +0000
Message-ID: <312484.rc1605430171@nixpkgs.nixlore.dev>
In-Reply-To: <312484.rc1605396888@nixpkgs.nixlore.dev>
References: <312484@nixpkgs.nixlore.dev> <312484.rc1605396888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312484#discussion_r1605430171
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -46,13 +47,23 @@ rustPlatform.buildRustPackage rec {
>      OPENSSL_NO_VENDOR = true;
>    };
>  
> +  # Fix for "Found argument '--test-threads' which wasn't expected, or isn't valid in this context"
> +  postPatch = ''

Here's a draft PR: https://github.com/NixOS/nixpkgs/pull/312505

This should target staging, right? As it probably causes rebuild for every single rust package.
