From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-core-utils: init at 5.14.1
Date: Sun, 15 Jun 2025 15:34:05 +0000
Message-ID: <400366.rc2148306843@nixpkgs.nixlore.dev>
In-Reply-To: <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
References: <400366@nixpkgs.nixlore.dev> <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400366#discussion_r2148306843
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  npmInstallFlags = [ "--omit=dev" ];
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
> +
> +  meta = {
> +    changelog = "https://github.com/${src.owner}/${src.repo}/blob/${src.rev}/CHANGELOG.md";
> +    description = "CLI tools for Node.js Core collaborators";
> +    homepage = "https://github.com/${src.owner}/${src.repo}";

You could also use `inherit (src.meta) homepage;`, but I would just put the full URL here
