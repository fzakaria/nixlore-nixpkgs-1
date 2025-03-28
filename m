From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnom: 0-unstable-2024-11-20 -> 0.3.0
Date: Fri, 28 Mar 2025 14:22:35 +0000
Message-ID: <394006.rc2018778831@nixpkgs.nixlore.dev>
In-Reply-To: <394006.patch.8b14e3d4b411@nixpkgs.nixlore.dev>
References: <394006@nixpkgs.nixlore.dev> <394006.patch.8b14e3d4b411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394006#discussion_r2018778831
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
> @@ -2,27 +2,37 @@
> [...]
> +  passthru.updateScript = writeShellScript "update-omnom" ''
> +    #!/usr/bin/env nix-shell
> +    set -e
> +    # Use Nixpkgs-provided tools
> +    NEW_VERSION=$(curl -s https://api.github.com/repos/asciimoo/omnom/releases/latest | jq -r .tag_name | sed 's/^v//')
> +    ${nix-update}/bin/nix-update omnom --version "$NEW_VERSION"
> +  '';
> +

I appreciate the effort, but you don't have to write an update script, yourself. You can just use [nix-update-script](https://github.com/NixOS/nixpkgs/tree/master/pkgs#automatic-package-updates):

```suggestion
  passthru.updateScript = nix-update-script { };
```
