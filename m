From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 01 Nov 2023 02:14:56 +0000
Message-ID: <262152.rc1378326484@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.166e47c58b24@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.166e47c58b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1378326484
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix
> @@ -0,0 +1,124 @@
> [...]
> +  '' + lib.concatMapStrings
> +    # TODO: Do not re-hash. Use nix-hash to convert hashes
> +    (drv: ''
> +      filename=$(basename "${lib.head drv.urls}")
> +      echo Bundling $filename ${lib.optionalString (drv?source_name) "from ${drv.source_name}"}
> +
> +      # 1. --repository_cache format:
> +      # 1.a. A file unde a content-hash directory

```suggestion
      # 1.a. A file under a content-hash directory
```
