From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbird: unbreak `netbird-ui` build
Date: Wed, 19 Mar 2025 08:32:01 +0000
Message-ID: <390989.rc2002737253@nixpkgs.nixlore.dev>
In-Reply-To: <390989.patch.cfef6f9cdfb8@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev> <390989.patch.cfef6f9cdfb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989#discussion_r2002737253
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  versionCheckProgramArg = "version";
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    tests.netbird = nixosTests.netbird;
> +    tests.netbird-ui = netbird-ui;

```suggestion
    tests = {
      nixos = nixosTests.netbird;
      withUI = netbird-ui;
    };
```
