From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Sat, 21 Feb 2026 14:55:38 +0000
Message-ID: <264799.rc2836254285@nixpkgs.nixlore.dev>
In-Reply-To: <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r2836254285
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bellepoule/package.nix b/pkgs/by-name/be/bellepoule/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    rmdir $out/usr
> +    runHook postFixup
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fencing tournaments management software";
> +    homepage = "http://betton.escrime.free.fr";
> +    changelog = "https://git.launchpad.net/bellepoule/log/?h=${version}";

```suggestion
    changelog = "https://git.launchpad.net/bellepoule/log/?h=${finalAttrs.version}";
```

_This_ is why we don't use `with lib;` 🙂
