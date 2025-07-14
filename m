From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Mon, 14 Jul 2025 11:43:33 +0000
Message-ID: <422975.rc2204693393@nixpkgs.nixlore.dev>
In-Reply-To: <422975.patch.71e3980f188d@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev> <422975.patch.71e3980f188d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#discussion_r2204693393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -444,6 +444,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pnpmDeps = pnpm.fetchDeps {
>      inherit (finalAttrs) pname version src;
>      hash = "...";
> +    fetcherVersion = 2;

I don't like that we write the fetcherVersion behind the hash. For all other fetchers we always we have the hash last which I think is usually a good indication that any change before it influences the hash.
