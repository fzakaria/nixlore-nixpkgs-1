From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devcontainer-cli: init at 0.53.0, nodePackages.node-pty: init at 1.0.0
Date: Tue, 28 Nov 2023 09:09:48 +0000
Message-ID: <267525.rc1407439687@nixpkgs.nixlore.dev>
In-Reply-To: <267525.rc1406885213@nixpkgs.nixlore.dev>
References: <267525@nixpkgs.nixlore.dev> <267525.rc1406885213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267525#discussion_r1407439687
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devcontainer-cli/package.nix b/pkgs/by-name/de/devcontainer-cli/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  nativeBuildInputs  = [
> +    makeWrapper
> +    nodejs
> +    prefetch-yarn-deps
> +    yarn
> +  ];
> +
> +  runtimeDependencies = [

Yes, the whole tool relies on these two for fetching, building and running its containers. It does so in this manner:

- [example of `git` usage](https://github.com/devcontainers/cli/blob/34f35c2e424dd681842c0ed22d4c4f7769673496/build/hygiene.js#L227)
- [example of `docker` usage](https://github.com/devcontainers/cli/blob/34f35c2e424dd681842c0ed22d4c4f7769673496/src/spec-node/featuresCLI/testCommandImpl.ts#L89)
