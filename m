From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Sat, 21 Feb 2026 14:56:46 +0000
Message-ID: <264799.rc2836255787@nixpkgs.nixlore.dev>
In-Reply-To: <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r2836255787
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bellepoule/package.nix b/pkgs/by-name/be/bellepoule/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +    mv $out/usr/* $out
> +    rmdir $out/usr
> +    runHook postFixup
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

use below as `lib.` wherever needed (#371862)
