From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: 0.13.2 -> 0.24.2, move to by-name, adopt
Date: Thu, 15 May 2025 15:51:57 +0000
Message-ID: <405121.rc2091507315@nixpkgs.nixlore.dev>
In-Reply-To: <405121.patch.29373c41f0bf@nixpkgs.nixlore.dev>
References: <405121@nixpkgs.nixlore.dev> <405121.patch.29373c41f0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405121#discussion_r2091507315
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    inherit version src;
> +    pnpmDeps = pnpm.fetchDeps {
> +      inherit (finalAttrs) pname version src;
> +      sourceRoot = "${finalAttrs.src.name}/web";
> +      hash = "sha256-lopCa7F/foZ42cAwCxE+TWAnglTZg8jY8eRWmeck/W8=";
> +    };
> +    pnpmRoot = "web";
> +    nativeBuildInputs = with pkgs; [

```suggestion
    nativeBuildInputs = [
```
Overlooked this last time. Looks okay otherwise.
