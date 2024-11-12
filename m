From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyi: init at 1.0.4
Date: Tue, 12 Nov 2024 20:57:34 +0000
Message-ID: <332964.rc1838761736@nixpkgs.nixlore.dev>
In-Reply-To: <332964.patch.b83ad8ea1e52@nixpkgs.nixlore.dev>
References: <332964@nixpkgs.nixlore.dev> <332964.patch.b83ad8ea1e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332964#discussion_r1838761736
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyi/package.nix b/pkgs/by-name/fy/fyi/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = {
> +    changelog = "https://codeberg.org/dnkl/fyi/releases/tag/${finalAttrs.version}";
> +    description = "Command line utility to create desktop notifications";
> +    homepage = "https://codeberg.org/dnkl/fyi";
> +    license = [ lib.licenses.mit ];
> +    mainProgram = "fyi";
> +    maintainers = with lib.maintainers; [ marnym ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = [ lib.systems.inspect.patterns.isLinux ];
```
Nit: you may want to use the new format for declaring platforms here.
