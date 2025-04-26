From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding package `slimjet`
Date: Sat, 26 Apr 2025 17:30:15 +0000
Message-ID: <402060.rc2061500276@nixpkgs.nixlore.dev>
In-Reply-To: <402060.patch.1199ca4dc731@nixpkgs.nixlore.dev>
References: <402060@nixpkgs.nixlore.dev> <402060.patch.1199ca4dc731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402060#discussion_r2061500276
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimjet/package.nix b/pkgs/by-name/sl/slimjet/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +      "amd64"
> +    else if stdenv.isx86_32 then
> +      "i386"
> +    else
> +      throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +  src = fetchurl {
> +    url = "http://www.slimjetbrowser.com/release/archive/${version}/slimjet_${suffix}.deb";
> +    hash = "sha256-RtDN2NXONfjHbnMC4Mk9fAwA4xrmfq3H9D/eFuazklY=";

It is very unlikely that slimjet_amd64.deb and slimjet_i386.deb have the same hash.

I'd usually do something like this:

```nix
passthru.sources = {
  "x86_64-linux" = fetchurl {
    url = "...";
    hash = "...";
  };
  "i686-linux" = fetchurl {
    url = "...";
    hash = "...";
  };
};

src = passthru.sources.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
