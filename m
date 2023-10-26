From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 16:09:40 +0000
Message-ID: <263598.rc1373416991@nixpkgs.nixlore.dev>
In-Reply-To: <263598.patch.c2a623b52a1f@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.patch.c2a623b52a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373416991
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -246,4 +246,106 @@ rec {
>          env = (args.env or {}) // { NIX_CFLAGS_COMPILE = toString (args.env.NIX_CFLAGS_COMPILE or "") + " ${toString compilerFlags}"; };
>        });
>      });
> +
> +  # Override SDK changes the SDK used to build the package. It does two things:
> +  # * It ensures that the compiler and bintools have the correct Libsystem version; and
> +  # * It replaces any SDK references with those in the SDK corresponding to darwinSdkVersion.

```suggestion
  # * Ensure that the compiler and bintools have the correct Libsystem version
  # * Replace any SDK references with those in the SDK corresponding to darwinSdkVersion.
```

Since the argument isn't necessarily an attrset with the `darwinSdkVersion` attribute, this reads a bit weird. Maybe "the requested version?"
