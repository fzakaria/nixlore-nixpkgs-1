From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-3ds: init at 0.1.3
Date: Mon, 23 Dec 2024 10:00:26 +0000
Message-ID: <367583.rc1895557141@nixpkgs.nixlore.dev>
In-Reply-To: <367583.patch.f99b8d30f3e0@nixpkgs.nixlore.dev>
References: <367583@nixpkgs.nixlore.dev> <367583.patch.f99b8d30f3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367583#discussion_r1895557141
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-3ds/package.nix b/pkgs/by-name/ca/cargo-3ds/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-3ds";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "rust3ds";
> +    repo = pname;

```suggestion
    repo = "cargo-3ds";
```
Do not superfluously reuse `pname`

This is considered a bad practice, as discussed in https://github.com/NixOS/nixpkgs/issues/277994.
