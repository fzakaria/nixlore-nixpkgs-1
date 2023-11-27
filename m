From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Mon, 27 Nov 2023 09:30:11 +0000
Message-ID: <270250.rc1405877433@nixpkgs.nixlore.dev>
In-Reply-To: <270250.r1749977556@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.r1749977556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1405877433
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/resources/default.nix b/pkgs/applications/system/resources/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "nokyan";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
> +  };

nit: consider using [`finalAttrs`](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes) (you'll need to replace more than the suggestion below)

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "resources";
  version = "1.2.1";

  src = fetchFromGitHub {
    owner = "nokyan";
    repo = finalAttrs.pname;
    rev = "refs/tags/v${finalAttrs.version}";
    hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
  };
```
