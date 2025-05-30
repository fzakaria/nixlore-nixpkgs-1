From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Fri, 30 May 2025 13:51:30 +0000
Message-ID: <390485.rc2115971990@nixpkgs.nixlore.dev>
In-Reply-To: <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2115971990
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -39,12 +45,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      nlohmann_json
> -    prometheus-cpp
> -    protobuf
>    ];
>  
> +  propagatedBuildInputs =
> +    [ abseil-cpp ]
> +    ++ lib.optionals enableGrpc [

```suggestion
  propagatedBuildInputs = lib.optionals enableGrpc [
```

External abseil-cpp shall be removed as per previous comment.
