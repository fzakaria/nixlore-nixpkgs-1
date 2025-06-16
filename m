From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-appraiser: init at 0.2.6, vscode-extensions.washan.cargo-appraiser: init at 0.2.2
Date: Mon, 16 Jun 2025 00:53:18 +0000
Message-ID: <410618.rc2148891098@nixpkgs.nixlore.dev>
In-Reply-To: <410618.patch.a3eecef5694b@nixpkgs.nixlore.dev>
References: <410618@nixpkgs.nixlore.dev> <410618.patch.a3eecef5694b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410618#discussion_r2148891098
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-appraiser/package.nix b/pkgs/by-name/ca/cargo-appraiser/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-+Mb1sSxaSoF/LNJo/Myb+ZYgpzhe8ltKMJ41KTlXLuQ=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  doCheck = false;

did
```
  checkFlags = [
    # uses hardcoded absolute filepath that does not exist
    "--skip=controller::audit::tests::test_audit_workspace"
    # uses hardcoded absolute windows filepath
    "--skip=usecase::document::tests::test_parse"
  ];
```
