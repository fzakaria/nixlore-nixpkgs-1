From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TSDuck updates and build fixes for Darwin
Date: Fri, 12 Jul 2024 20:14:42 +0000
Message-ID: <306636.rc1676418597@nixpkgs.nixlore.dev>
In-Reply-To: <306636.patch.88fc8ce12390@nixpkgs.nixlore.dev>
References: <306636@nixpkgs.nixlore.dev> <306636.patch.88fc8ce12390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306636#discussion_r1676418597
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -66,16 +66,22 @@ stdenv.mkDerivation rec {
>      "NOPCSC=1"
>      "NORIST=1"
>      "NOVATEK=1"
> -  ] ++ installFlags;
> +  ] ++ installFlags ++ extraFlags;

Using `lib.optionals` instead of `if … then … else` allows to inline conditional flags conveniently:
```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    "NOTEST=1"
    "CXXFLAGS_EXTRA=-Wno-unsafe-buffer-usage"
  ] ++ installFlags;
```
