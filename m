From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Mon, 28 Apr 2025 23:42:38 +0000
Message-ID: <400417.rc2065034485@nixpkgs.nixlore.dev>
In-Reply-To: <400417.patch.36d605e6d357@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.patch.36d605e6d357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2065034485
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +        install -m 755 sui* move-analyzer $out/bin
> +        runHook postInstall
> +      '';
> +      doCheck = true;
> +      nativeInstallCheckInputs = [ versionCheckHook ];
> +      meta = {
> +        longDescription = "Sui, a next-generation smart contract platform with high throughput, low latency, and an asset-oriented programming model powered by the Move programming language";
> +        homepage = "https://sui.io/";

```suggestion
        homepage = "https://sui.io/";
        downloadPage = "https://github.com/MystenLabs/sui";
        changelog = "https://github.com/MystenLabs/sui/releases/tag/${finalAttrs.version}";
```
