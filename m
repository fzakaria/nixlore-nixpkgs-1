From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobufVersions: init, add protobuf_22
Date: Wed, 03 Jan 2024 23:23:58 +0000
Message-ID: <272830.rc1441086304@nixpkgs.nixlore.dev>
In-Reply-To: <272830.patch.c8454bfae3b3@nixpkgs.nixlore.dev>
References: <272830@nixpkgs.nixlore.dev> <272830.patch.c8454bfae3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272830#discussion_r1441086304
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24574,20 +24574,20 @@ with pkgs;
> [...]
> -    abseil-cpp = abseil-cpp_202308;
> -  };
> -  protobuf_24 = callPackage ../development/libraries/protobuf/24.nix { };
> -  protobuf_23 = callPackage ../development/libraries/protobuf/23.nix { };
> -  protobuf_21 = callPackage ../development/libraries/protobuf/21.nix {
> -    abseil-cpp = abseil-cpp_202103;
> -  };
> +  protobufVersions = lib.recurseIntoAttrs (import ../development/libraries/protobuf {

```suggestion
  protobufVersions = import ../development/libraries/protobuf {
```
Since we re-expose these at the top-level, we should probably avoid exposing them to hydra twice.
