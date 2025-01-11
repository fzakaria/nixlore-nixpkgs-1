From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Sat, 11 Jan 2025 00:53:08 +0000
Message-ID: <368124.rc1911780611@nixpkgs.nixlore.dev>
In-Reply-To: <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1911780611
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/upctl";
> +  versionCheckProgramArg = [ "version" ];
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    updateScript = lib.nix-update-script { };

This updateScript doesn't eval, fixed in https://github.com/NixOS/nixpkgs/pull/372805.
