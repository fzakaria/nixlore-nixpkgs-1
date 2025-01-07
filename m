From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phase-cli: init at 1.18.6
Date: Tue, 07 Jan 2025 17:00:26 +0000
Message-ID: <370308.rc1905787863@nixpkgs.nixlore.dev>
In-Reply-To: <370308.rc1905731289@nixpkgs.nixlore.dev>
References: <370308@nixpkgs.nixlore.dev> <370308.rc1905731289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370308#discussion_r1905787863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase-cli/package.nix b/pkgs/by-name/ph/phase-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "Securely manage and sync environment variables with Phase";
> +    homepage = "https://github.com/phasehq/cli";
> +    changelog = "https://github.com/phasehq/cli/releases/tag/v${version}";

Okay. There's no issue in this case btw because finalAttrs isn't used: https://github.com/NixOS/nixpkgs/issues/367739
