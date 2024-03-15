From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Fri, 15 Mar 2024 00:41:12 +0000
Message-ID: <291462.rc1525631953@nixpkgs.nixlore.dev>
In-Reply-To: <291462.patch.d8303e30f5b2@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev> <291462.patch.d8303e30f5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#discussion_r1525631953
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta = with lib; {
> +    description = "Magika: Detect file content types with deep learning";
> +    homepage = "https://github.com/google/magika";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mihaimaruseac ];
> +    mainProgram = "magika";
> +    # Currently, disabling on AArch64 as it onnx runtime crashes on ofborg
> +    broken = stdenv.isAarch64;

```suggestion
    broken = stdenv.isAarch64 && stdenv.isLinux;
```

darwin one did build
