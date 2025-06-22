From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Sun, 22 Jun 2025 12:08:02 +0000
Message-ID: <379994.rc2160318328@nixpkgs.nixlore.dev>
In-Reply-To: <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2160318328
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  postFixup =
> +    let
> +      script = writeShellScript "hyprpanel" ''
> +        if [ "$#" -eq 0 ]; then
> +          exec @out@/bin/.hyprpanel

```suggestion
          exec ${placeholder "out"}/bin/.hyprpanel
```

Then we I can get rid of the below substitution I suppose.
