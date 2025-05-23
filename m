From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Fri, 23 May 2025 15:24:43 +0000
Message-ID: <407434.rc2104826587@nixpkgs.nixlore.dev>
In-Reply-To: <407434.patch.60f39b66f57f@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev> <407434.patch.60f39b66f57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#discussion_r2104826587
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +  cacert,
> +}:
> +{
> +  fetchDenoDeps =
> +    {
> +      name ? "deno-deps",
> +      src,
> +      hash,

this should take `? lib.fakeHash` as a default argument. That way we don't hassle the user with providing a placeholder hash.
