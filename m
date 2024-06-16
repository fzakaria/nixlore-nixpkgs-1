From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Sun, 16 Jun 2024 20:11:50 +0000
Message-ID: <288691.rc1641971212@nixpkgs.nixlore.dev>
In-Reply-To: <288691.patch.29e9baf2fd0f@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev> <288691.patch.29e9baf2fd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#discussion_r1641971212
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/default.nix b/pkgs/tools/package-management/akku/default.nix
> @@ -1,42 +1,65 @@
> [...]
> +        { version, dependencies, dev-dependencies, license, url, sha256, source, synopsis ? "", homepage ? "", ... }:
> +        (akkuDerivation rec {
> +          inherit version;
> +          name = "${pname}-${version}";
> +          src = fetchAkku {
> +            inherit url;
> +            name = pname;
> +            sha256 = "${sha256}";

I think you can inherit this just as well.
