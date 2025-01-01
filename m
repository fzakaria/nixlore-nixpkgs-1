From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Wed, 01 Jan 2025 01:16:24 +0000
Message-ID: <367466.rc1900303607@nixpkgs.nixlore.dev>
In-Reply-To: <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1900303607
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  cargoHash = "sha256-z7VAKU4bi6pX2z4jCKWDfQt8FFLN7ugnW2LOy6IHz/w=";
> +
> +  env = {
> +    PROTOC = lib.getExe protobuf;
> +    PROTOC_INCLUDE = "${protobuf}/include";
> +
> +    VERGEN_GIT_COMMIT_DATE = "2024-12-23";
> +    VERGEN_GIT_SHA = src.tag;

```suggestion
    VERGEN_GIT_SHA = "v${version}";
```
It's better not to rely on `src` fields as they might not be available when overriding `src`.
