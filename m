From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sat, 03 May 2025 23:26:33 +0000
Message-ID: <403889.rc2072483546@nixpkgs.nixlore.dev>
In-Reply-To: <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072483546
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +        chmod -w+x oakctl
> +
> +        cp oakctl $out/bin/oakctl
> +      '';
> +
> +  # Note: The command 'oakctl self-update' won't work as the binary is located in the nix/store
> +  meta = {
> +    description = "oakctl CLI tool for Luxonis devices";

```suggestion
    description = "Tool to interact with Luxonis OAK4 cameras";
```

As per [conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes), description must:
- be capitalized
- not start with the package name (and not refer to it)
