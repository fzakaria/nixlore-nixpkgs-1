From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.grpc: use shared system grpc
Date: Thu, 28 Dec 2023 17:28:06 +0000
Message-ID: <277292.rc1437797831@nixpkgs.nixlore.dev>
In-Reply-To: <277292.patch.4be58c5f975a@nixpkgs.nixlore.dev>
References: <277292@nixpkgs.nixlore.dev> <277292.patch.4be58c5f975a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277292#discussion_r1437797831
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
> @@ -1,19 +1,28 @@
> [...]
>  buildPecl {
>    pname = "grpc";
> -  version = "1.56.0";
> +  version = grpc.version;
> +  src = grpc.src;
>  
> -  sha256 = "sha256-uzxYMUzExMBDtwv3FipOuuUHg0v1wqAUtn69jXAQnf4=";
> +  sourceRoot = "source/src/php/ext/grpc";

Slightly less fragile:

```suggestion
  sourceRoot = "${grpc.src.name}/src/php/ext/grpc";
```

Though ideally, we would have a separate variable for entering a directory after entering a source root.
