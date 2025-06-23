From: "Corristo" <Corristo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Mon, 23 Jun 2025 07:11:47 +0000
Message-ID: <390485.rc2160880302@nixpkgs.nixlore.dev>
In-Reply-To: <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2160880302
X-GitHub-Login: Corristo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -39,12 +44,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      nlohmann_json
> -    prometheus-cpp
> -    protobuf
>    ];
>  
> +  propagatedBuildInputs =
> +    lib.optionals enableGrpc [
> +      protobuf

protobuf is not only required by the grpc exporter, but also by the http exporter. The condition for `lib.optionals` therefore should be `(enableGrpc || enableHttp)`.
