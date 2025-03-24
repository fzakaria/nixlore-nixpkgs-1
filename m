From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openstack-rs: init at 0.10.0
Date: Mon, 24 Mar 2025 16:49:01 +0000
Message-ID: <391649.rc2010568623@nixpkgs.nixlore.dev>
In-Reply-To: <391649.patch.3c6a660329bc@nixpkgs.nixlore.dev>
References: <391649@nixpkgs.nixlore.dev> <391649.patch.3c6a660329bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391649#discussion_r2010568623
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstack-rs/package.nix b/pkgs/by-name/op/openstack-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-S4FivjHkWC5tA1l4cheJsTECRfv8zyQbR88BqCeKFuc=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  versionCheckProgramArg = "--version";

first line is what versionCheckHook does automatically, and the second is unnecessary because versionCheckHook will try --version by default.
```suggestion
```
