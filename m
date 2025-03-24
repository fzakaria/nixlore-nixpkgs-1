From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyaa: init at 0.9.1
Date: Mon, 24 Mar 2025 23:08:04 +0000
Message-ID: <392566.rc2011041498@nixpkgs.nixlore.dev>
In-Reply-To: <392566.patch.2e803153e69d@nixpkgs.nixlore.dev>
References: <392566@nixpkgs.nixlore.dev> <392566.patch.2e803153e69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392566#discussion_r2011041498
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nyaa/package.nix b/pkgs/by-name/ny/nyaa/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-oCe0Yn0DuwF7rG+MGBGQ0Fsgt3c4Wju7uFkp3+IiP0I=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

> versionCheckProgramArg = "--version";

You can drop this line, https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md states that 

> versionCheckProgramArg: The argument that needs to be passed to versionCheckProgram. If undefined the hook tries first --help and then --version. Examples: version, -V, -v.

So it will succeed even without the explicit `--version`, also hopefully making this a bit more robust if they ever change the argument.
