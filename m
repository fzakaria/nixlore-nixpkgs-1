From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at v1.4.0
Date: Sat, 07 Jun 2025 19:30:25 +0000
Message-ID: <414826.rc2134102906@nixpkgs.nixlore.dev>
In-Reply-To: <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
References: <414826@nixpkgs.nixlore.dev> <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414826#discussion_r2134102906
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gradia";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "AlexanderVanhee";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "gradia";
```
pname in source fetching is a discouraged pattern due to overlay stability considerations (among other things), see also https://github.com/NixOS/nixpkgs/issues/277994
