From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpar: init at 0.5
Date: Sun, 27 Oct 2024 05:09:48 +0000
Message-ID: <351259.rc1817983306@nixpkgs.nixlore.dev>
In-Reply-To: <351259.patch.4b00d53b593d@nixpkgs.nixlore.dev>
References: <351259@nixpkgs.nixlore.dev> <351259.patch.4b00d53b593d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351259#discussion_r1817983306
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpar/package.nix b/pkgs/by-name/xp/xpar/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "kspalaiologos";
> +    repo = "xpar";
> +    rev = version;
> +    hash = "sha256-DMUDWQqYSQjGxYOpcfwNaaM21avcZ1w3IqEhuOaabrw=";
> +  };

Better:
```suggestion

stdenv.mkDerivation (finalAttrs: {
  pname = "xpar";
  version = "0.5";

  src = fetchFromGitHub {
    owner = "kspalaiologos";
    repo = "xpar";
    rev = finalAttrs.version;
    hash = "sha256-DMUDWQqYSQjGxYOpcfwNaaM21avcZ1w3IqEhuOaabrw=";
  };
```
