From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Wed, 30 Jul 2025 15:12:43 +0000
Message-ID: <409797.rc2243046912@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2236495921@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2236495921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2243046912
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -484,4 +489,38 @@ rec {
> [...]
> +      regex = "([0-9]+\.[0-9]+)\.([0-9]+)";
> +      # we have to call toString here in case version is an attrset with __toString attribute
> +      versionMatch = builtins.match regex (toString version);
> +    in
> +    if versionMatch == null then
> +      {
> +        success = false;
> +        value = throw "version ${version} doesn't match regex `${regex}`";

Done.
