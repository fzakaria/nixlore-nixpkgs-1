From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-cli: init at v1.8.24285.1
Date: Thu, 30 Jan 2025 07:22:14 +0000
Message-ID: <376403.rc1935121428@nixpkgs.nixlore.dev>
In-Reply-To: <376403.patch.da4b0d1e4410@nixpkgs.nixlore.dev>
References: <376403@nixpkgs.nixlore.dev> <376403.patch.da4b0d1e4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376403#discussion_r1935121428
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-cli/package.nix b/pkgs/by-name/qb/qbittorrent-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "-f"
> +    "net6"
> +  ];
> +  selfContainedBuild = true;
> +
> +  projectFile = "src/QBittorrent.CommandLineInterface/QBittorrent.CommandLineInterface.csproj";
> +  executables = [ "qbt" ];
> +

```suggestion
  executables = [ "qbt" ];
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/qbt";
  versionCheckProgramArg = [ "--version" ];
  doInstallheck = true;

```

Can you try adding this please ?
