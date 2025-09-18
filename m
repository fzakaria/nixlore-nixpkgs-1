From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Thu, 18 Sep 2025 00:31:42 +0000
Message-ID: <414522.rc2357145507@nixpkgs.nixlore.dev>
In-Reply-To: <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2357145507
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  # https://github.com/inngest/inngest/blob/main/.goreleaser.yml#L9
> +  env.CGO_ENABLED = 0;
> +
> +  subPackages = [ "cmd/" ];
> +
> +  passthru.updateScript = writeScript "update-inngest" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i nu -p nushell common-updater-scripts nix-update

Non-blocking suggestion: Add `-I` flag so that it uses the nixpkgs of the worktree, and not whatever is on your system.
```suggestion
    #!/usr/bin/env nix-shell
    #! nix-shell -I.
    #! nix-shell -i nu 
    #! nix-shell -p nushell common-updater-scripts nix-update
```
