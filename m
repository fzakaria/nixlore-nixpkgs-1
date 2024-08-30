From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Fri, 30 Aug 2024 10:39:58 +0000
Message-ID: <332733.rc1738398655@nixpkgs.nixlore.dev>
In-Reply-To: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1738398655
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -1,29 +1,41 @@
> [...]
> -
> +  src =
> +    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +in
> +stdenv.mkDerivation {
> +  pname = "bilibili";
> +  inherit src;
> +  inherit version;

```suggestion
  inherit src version;
```
