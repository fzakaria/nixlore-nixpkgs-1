From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duplicacy-web init at 1.8.1
Date: Tue, 21 May 2024 19:34:00 +0000
Message-ID: <311512.rc1608861276@nixpkgs.nixlore.dev>
In-Reply-To: <311512.patch.83a5a74acdc8@nixpkgs.nixlore.dev>
References: <311512@nixpkgs.nixlore.dev> <311512.patch.83a5a74acdc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311512#discussion_r1608861276
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicacy-web/package.nix b/pkgs/by-name/du/duplicacy-web/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "duplicacy-web";
> +  version = version;
> +
> +  src = fetchurl {
> +    url = urls.${stdenv.hostPlatform.system};
> +    sha256 = hashes.${stdenv.hostPlatform.system};
> +  };

Honestly I would just do something like this
```nix
let 
  inherit (stdenv.hostPlatform) system;

  platforms = {
    x86_64-linux = {
      url = "...";
      hash = "...";
    };
    #...
  };
in
stdenv.mkDerivation {
  #...
  src = fetchurl (platforms.${system} or throw "Unsupported system: ${system}");
  #...
  meta = {
    platforms = lib.attrNames platforms;
    #...
  };
}
```
