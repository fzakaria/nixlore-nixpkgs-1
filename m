From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Tue, 02 Apr 2024 17:17:48 +0000
Message-ID: <299579.rc1548276174@nixpkgs.nixlore.dev>
In-Reply-To: <299579.rc1546848392@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev> <299579.rc1546848392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1548276174
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +, withLibsecret ? true
> +, libadwaita
> +, exempi
> +, cargo
> +, rustPlatform
> +}:
> +
> +stdenv.mkDerivation rec {

> Sorry, it is the first one I package for nixpkgs so I don't know everything. I don't understand the purpose of using "finalAttrs" here rather than "rec" ?

To make overriding easier, see https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1979152319

> And more, how to pass the attribute "src" to mkDerivation (finalAttrs: { … }) ?

Use `finalAttrs.src`, for example: `"${finalAttrs.src}/.../..."`
