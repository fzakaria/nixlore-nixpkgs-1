From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: init at 1.0.3
Date: Sat, 04 May 2024 10:24:03 +0000
Message-ID: <308567.rc1589954575@nixpkgs.nixlore.dev>
In-Reply-To: <308567.patch.8d285d87723d@nixpkgs.nixlore.dev>
References: <308567@nixpkgs.nixlore.dev> <308567.patch.8d285d87723d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308567#discussion_r1589954575
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dummyhttp/package.nix b/pkgs/by-name/du/dummyhttp/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "dummyhttp";
> +  version = "1.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "svenstaro";
> +    repo = pname;

```suggestion
    repo = "dummyhttp";
```

It is not recommended to reference `pname` from behind. ref: https://github.com/NixOS/nixpkgs/issues/277994
