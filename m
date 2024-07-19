From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 22:17:58 +0000
Message-ID: <328519.rc1685051473@nixpkgs.nixlore.dev>
In-Reply-To: <328519.r2189438144@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.r2189438144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685051473
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  buildInputs = [ go ];
> +
> +  patchPhase = let
> +    goSrc = fetchFromGitHub {
> +      owner = "golang";
> +      repo = "go";
> +      rev = "release-branch.go${finalAttrs.version}";

The golang repo branches do not use the patch-number, so let's strip it (see https://github.com/golang/go/tree/release-branch.go1.22):
```suggestion
      rev = "release-branch.go${lib.versions.majorMinor finalAttrs.version}";
```
