From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Sat, 28 Dec 2024 19:41:34 +0000
Message-ID: <367466.rc1898979355@nixpkgs.nixlore.dev>
In-Reply-To: <367466.rc1895074386@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.rc1895074386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1898979355
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  perl,
> +  rocksdb,
> +  protobuf,
> +  cmake,
> +  restate,
> +}:
> +let
> +  # Have to link against this fork until this PR is merged

On testing I have realized that it needs more than a single PR I have mentioned to build. A diff against their fork generates 12 patches, so I have removed the nixpkgs input altogether, now `rustPlatform.buildRustPackage` builds it instead. I think, that a benefit of this approach, is that rocksdb is linked statically then.
