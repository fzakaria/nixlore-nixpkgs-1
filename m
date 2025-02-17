From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 13:02:46 +0000
Message-ID: <382774.rc1958196869@nixpkgs.nixlore.dev>
In-Reply-To: <382774.patch.b69aac591a9f@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.patch.b69aac591a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958196869
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-Yti1KKJDRXMhDo84/ymZk2AkWp9HtU2LW2h63gfzIGY=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";

I think it is discouraged to use mainProgram here. The version check works without this line.
