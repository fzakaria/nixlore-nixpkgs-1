From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions: use fetchCargoVendor
Date: Tue, 28 Jan 2025 18:34:03 +0000
Message-ID: <377518.rc1932676411@nixpkgs.nixlore.dev>
In-Reply-To: <377518.patch.ccb11cb38af2@nixpkgs.nixlore.dev>
References: <377518@nixpkgs.nixlore.dev> <377518.patch.ccb11cb38af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377518#discussion_r1932676411
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -54,18 +55,42 @@ lib.makeExtensible (self: {
> [...]
> +        rev = version;
> +        hash = "sha256-hiGtfzxFkDc9TSYsb96Whg0vnqBVV7CUxyscZNhed0U=";
> +      };
> +
> +      docCargoDeps = rustPlatform.fetchCargoVendor {
> +        name = "lix-doc-${version}";
> +        inherit src;
> +        sourceRoot = "${src.name or src}/lix-doc";

Unrelated to this PR:
I know this is copied from `doc/default.nix`, but do you know any case where `${src}/lix-doc` would ever be correct? Isn't that a non-writable location always?
