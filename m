From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grun: init at 0.9.3
Date: Wed, 18 Oct 2023 20:17:51 +0000
Message-ID: <261810.rc1364486833@nixpkgs.nixlore.dev>
In-Reply-To: <261810.patch.b4a77c9fad22@nixpkgs.nixlore.dev>
References: <261810@nixpkgs.nixlore.dev> <261810.patch.b4a77c9fad22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261810#discussion_r1364486833
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grun/package.nix b/pkgs/by-name/gr/grun/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "grun";
> +  version = "0.9.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "lrgc";
> +    repo = "grun";
> +    rev = "release_0_9_3";

```suggestion
    rev = "release_${lib.replaceStrings [ "." ] [ "_" ] version}";
```
