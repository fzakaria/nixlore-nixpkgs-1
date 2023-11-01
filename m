From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 01 Nov 2023 02:57:41 +0000
Message-ID: <262152.rc1378344814@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1378344814
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -0,0 +1,603 @@
> [...]
> +    installShellCompletion --fish \
> +      --name bazel.fish \
> +      ./bazel_src/output/bazel-complete.fish
> +  '';
> +
> +  # Install check fails on `aarch64-darwin`
> +  # https://github.com/NixOS/nixpkgs/issues/145587
> +  doInstallCheck = false; #stdenv.hostPlatform.system != "aarch64-darwin";

Is this change intentional or just something while testing? Also the tests pass on `aarch64-darwin` now so maybe we don't need to skip the install check.
