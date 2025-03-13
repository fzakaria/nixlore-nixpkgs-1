From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cobalt: move to by-name and modernize
Date: Thu, 13 Mar 2025 10:51:30 +0000
Message-ID: <389398.rc1993260957@nixpkgs.nixlore.dev>
In-Reply-To: <389398.rc1992768214@nixpkgs.nixlore.dev>
References: <389398@nixpkgs.nixlore.dev> <389398.rc1992768214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389398#discussion_r1993260957
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cobalt/package.nix b/pkgs/by-name/co/cobalt/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-j2xmEoMV7lVhqj4lKWA3QdEDEGUpRlZc4ikZoDQJlB8=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];
> +  versionCheckProgram = "${placeholder "out"}/bin/cobalt";

Here it's not but removing it breaks overrides if someone renames pname. I believe the hook inherits the binary name from pname.
