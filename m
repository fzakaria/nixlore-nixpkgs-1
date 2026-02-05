From: "JulesdeCube" <JulesdeCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebius: init at 0.12.64
Date: Thu, 05 Feb 2026 11:15:35 +0000
Message-ID: <411625.rc2768506736@nixpkgs.nixlore.dev>
In-Reply-To: <411625.patch.fa7a75a14582@nixpkgs.nixlore.dev>
References: <411625@nixpkgs.nixlore.dev> <411625.patch.fa7a75a14582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411625#discussion_r2768506736
X-GitHub-Login: JulesdeCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebius/package.nix b/pkgs/by-name/ne/nebius/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    ''
> +      runHook preInstall
> +      mkdir -p -- "$out/bin"
> +      cp -- "$src" "$out/bin/nebius"
> +      chmod +x -- "$out/bin/nebius"
> +    ''
> +    + lib.optionalString withShellCompletions ''
> +      for shell in bash zsh; do

nebius cli also support `fish` shell:


```suggestion
      for shell in bash zsh fish; do
```
