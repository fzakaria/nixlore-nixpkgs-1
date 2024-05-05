From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrs: init at 0.2.8
Date: Sun, 05 May 2024 12:06:14 +0000
Message-ID: <307037.rc1590295227@nixpkgs.nixlore.dev>
In-Reply-To: <307037.patch.f0d5255debf0@nixpkgs.nixlore.dev>
References: <307037@nixpkgs.nixlore.dev> <307037.patch.f0d5255debf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307037#discussion_r1590295227
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adrs/package.nix b/pkgs/by-name/ad/adrs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "adrs";
> +  version = "0.2.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "joshrotenberg";
> +    repo = pname;

```suggestion
    repo = "adrs";
```

It is not recommended to reference `pname` from behind. ref: https://github.com/NixOS/nixpkgs/issues/277994
