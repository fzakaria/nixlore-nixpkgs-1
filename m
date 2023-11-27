From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.20.1
Date: Mon, 27 Nov 2023 13:37:08 +0000
Message-ID: <267080.rc1406169355@nixpkgs.nixlore.dev>
In-Reply-To: <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev> <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080#discussion_r1406169355
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    fuse
> +    libgcrypt
> +    openssl
> +    protobuf
> +    systemd
> +  ];
> +  strictDeps = true;
> +  cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];

```suggestion
  cmakeFlags = [
    "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system"
    "-DPROTOBUF_PROTOC_C_EXECUTABLE=${lib.getExe' buildPackages.protobufc "protoc-c"}"
  ];
```
