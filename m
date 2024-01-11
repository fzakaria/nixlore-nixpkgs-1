From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbset: init at 2.1
Date: Thu, 11 Jan 2024 18:26:34 +0000
Message-ID: <280194.rc1449245501@nixpkgs.nixlore.dev>
In-Reply-To: <280194.patch.8a3f2075687e@nixpkgs.nixlore.dev>
References: <280194@nixpkgs.nixlore.dev> <280194.patch.8a3f2075687e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280194#discussion_r1449245501
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbset/package.nix b/pkgs/by-name/fb/fbset/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fbset";
> +  version = "2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sudipm-mukherjee";
> +    repo = "fbset";
> +    rev = "debian/${finalAttrs.version}-33";

Why not make `-33` part of `version`? (On the next version bump, the `-33` will change, right?)
