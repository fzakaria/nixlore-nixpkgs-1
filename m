From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvino: 2024.1.0 -> 2024.2.0; fix aarch64-linux build; tbb_2021_5: init
Date: Mon, 17 Jun 2024 19:54:22 +0000
Message-ID: <320547.rc1643363260@nixpkgs.nixlore.dev>
In-Reply-To: <320547.patch.04a04bf44a32@nixpkgs.nixlore.dev>
References: <320547@nixpkgs.nixlore.dev> <320547.patch.04a04bf44a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320547#discussion_r1643363260
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_5.nix b/pkgs/development/libraries/tbb/2021_5.nix
> @@ -0,0 +1,71 @@
> [...]
> +    })
> +  ];
> +
> +  # Disable failing test on musl
> +  # test/conformance/conformance_resumable_tasks.cpp:37:24: error: ‘suspend’ is not a member of ‘tbb::v1::task’; did you mean ‘tbb::detail::r1::suspend’?
> +  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
> +    substituteInPlace test/CMakeLists.txt \
> +      --replace 'conformance_resumable_tasks' ""

```suggestion
      --replace-fail 'conformance_resumable_tasks' ""
```
