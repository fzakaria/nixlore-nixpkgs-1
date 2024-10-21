From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvmm: init at 0-unstable-2024-10-19
Date: Mon, 21 Oct 2024 07:50:44 +0000
Message-ID: <350104.rc1808273504@nixpkgs.nixlore.dev>
In-Reply-To: <350104.patch.c6b1e1cf52bb@nixpkgs.nixlore.dev>
References: <350104@nixpkgs.nixlore.dev> <350104.patch.c6b1e1cf52bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350104#discussion_r1808273504
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvmm/package.nix b/pkgs/by-name/op/openvmm/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rev = "2e5acb8ab89b75d6ff59d537e9f21445d830386d";
> +    hash = "sha256-Fi5hDFV2SfpqJjXSc7YwlNDnoL5TTgiqmFMt+ls2Uu4=";
> +  };
> +
> +  env = {
> +    # Needed to get openssl-sys to use pkg-config.
> +    OPENSSL_NO_VENDOR = 1;
> +    PROTOC = "${protobuf}/bin/protoc";

```suggestion
    PROTOC = "${buildPackages.protobuf}/bin/protoc";
```

Or alternatively just set it to `protoc` (or maybe you can omit it?) and add protobuf to `nativeBuildInputs`.
