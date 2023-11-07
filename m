From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Tue, 07 Nov 2023 11:54:31 +0000
Message-ID: <265694.rc1384801881@nixpkgs.nixlore.dev>
In-Reply-To: <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev> <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#discussion_r1384801881
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "-DProtobuf_PROTOC_EXECUTABLE=${lib.getExe protobuf}"
> +    "-DReadline_INCLUDE_DIR=${lib.getDev readline}/include/readline"
> +    "-DReadline_LIBRARY=${lib.getLib readline}/lib/libreadline.so"
> +    "-DReadline_ROOT_DIR=${lib.getDev readline}"
> +    "-DTOR_DIR=${lib.makeBinPath [ tor ]}"
> +    "-DTOR_VERSION=${tor.version}"
> +  ];
> +

You could add [a simple test](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion), to make sure that
1. Dynamic linking isn't broken, and
2. The source produced the correct version

```suggestion

  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
    command = ''
      QT_QPA_PLATFORM=minimal ${finalAttrs.finalPackage.meta.mainProgram} --version
    '';
  };
  
```

It can't check if the actual GUI works, but perhaps better than nothing.
