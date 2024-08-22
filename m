From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clicker: init at v0.3.1
Date: Thu, 22 Aug 2024 14:54:26 +0000
Message-ID: <330684.rc1727217357@nixpkgs.nixlore.dev>
In-Reply-To: <330684.patch.ff0d3ad15379@nixpkgs.nixlore.dev>
References: <330684@nixpkgs.nixlore.dev> <330684.patch.ff0d3ad15379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330684#discussion_r1727217357
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    wayland
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "phonetic112";
> +    repo = "wl-clicker";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-0ddi383ilxqm0nvn05asn6m77sgi96fw07np95wx089a97b0mr8y";

Sorry, I didn't quite explain how to get the proper SRI hash.
You cannot use the base32 hash as-is, you can convert between them like so:

```console
$ nix-hash --to-sri --type sha256 0ddi383ilxqm0nvn05asn6m77sgi96fw07np95wx089a97b0mr8y
sha256-HuUK1kkqIdB5SdcewJ1J8elzqrFaFWC3BRV3GgcasTU=
```
