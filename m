From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovi-tool: init at 2.2.0
Date: Mon, 10 Mar 2025 19:43:09 +0000
Message-ID: <383196.rc1987916661@nixpkgs.nixlore.dev>
In-Reply-To: <383196.rc1987914705@nixpkgs.nixlore.dev>
References: <383196@nixpkgs.nixlore.dev> <383196.rc1987914705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383196#discussion_r1987916661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovi_tool/package.nix b/pkgs/by-name/do/dovi_tool/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = [
> +    fontconfig
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-pwB6QBLeHALbYZHzTBm/ODLPHhxM3B5n+B/0iXYNuVc=";

Also, please add
```nix
nativeInstallCheckInputs = [
  versionCheckHook
];
versionCheckProgram = "${placeholder "out"}/bin/dovi_tool";
versionCheckProgramArg = "--version";
doInstallCheck = true;
```
right before `passthru`.
It might not work, so test it locally first.
