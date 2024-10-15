From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Tue, 15 Oct 2024 20:18:26 +0000
Message-ID: <348821.rc1801856439@nixpkgs.nixlore.dev>
In-Reply-To: <348821.patch.a97965860486@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev> <348821.patch.a97965860486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#discussion_r1801856439
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "msedgedriver";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://msedgedriver.azureedge.net/${version}/edgedriver_linux64.zip";
> +    inherit hash;
> +  };

`channel` is not used anywhere, can be deleted.
`hash` is only used at one place, it can be moved there.
`version` is used multiple times. For builders like `stdenv.mkDerivation`, the `finalAttrs` pattern is preferred over `let-in`.
```suggestion

stdenv.mkDerivation (finalAttrs: {
  pname = "msedgedriver";
  version = "129.0.2792.91";

  src = fetchurl {
    url = "https://msedgedriver.azureedge.net/${finalAttrs.version}/edgedriver_linux64.zip";
    hash = "sha256-69+quFNgjioVBtsRSZDPBYXWhtCvX6cZ5TqGhhf5Ht8=";
  };
```
