From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theforceengine: modernize
Date: Sat, 26 Apr 2025 13:47:54 +0000
Message-ID: <402017.rc2061317876@nixpkgs.nixlore.dev>
In-Reply-To: <402017.patch.0567223d2d5c@nixpkgs.nixlore.dev>
References: <402017@nixpkgs.nixlore.dev> <402017.patch.0567223d2d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402017#discussion_r2061317876
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/theforceengine/package.nix b/pkgs/by-name/th/theforceengine/package.nix
> @@ -14,20 +15,14 @@
> [...]
>    pname = "theforceengine";
>    version = "1.22.300";
>  
>    src = fetchFromGitHub {
>      owner = "luciusDXL";
>      repo = "TheForceEngine";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Since you're modernising the package already, might as well switch to `tag`.
