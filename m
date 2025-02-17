From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsonschema-cli: init at 0.29.0
Date: Mon, 17 Feb 2025 13:26:26 +0000
Message-ID: <382774.rc1958238694@nixpkgs.nixlore.dev>
In-Reply-To: <382774.rc1958196869@nixpkgs.nixlore.dev>
References: <382774@nixpkgs.nixlore.dev> <382774.rc1958196869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382774#discussion_r1958238694
X-GitHub-Login: kachick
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

https://github.com/NixOS/nixpkgs/blob/6d0e5aea88d0f8fa0d0e1258c65c4f799c46717e/doc/hooks/versionCheckHook.section.md?plain=1#L34


The default depends on `pname`. It sounds robust to me to specify `meta.mainProgram`.
