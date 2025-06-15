From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-java: init at 1.73.0
Date: Sun, 15 Jun 2025 13:56:14 +0000
Message-ID: <415329.rc2148058164@nixpkgs.nixlore.dev>
In-Reply-To: <415329.patch.e61405763d87@nixpkgs.nixlore.dev>
References: <415329@nixpkgs.nixlore.dev> <415329.patch.e61405763d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415329#discussion_r2148058164
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix b/pkgs/by-name/pr/protoc-gen-grpc-java/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  meta = {
> +    description = "gRPC Java Codegen Plugin for Protobuf Compiler";
> +    longDescription = ''
> +      This generates the Java interfaces out of the service definition from a `.proto` file.
> +      It works with the Protobuf Compiler (`protoc`).
> +    '';
> +    changelog = "https://github.com/grpc/grpc-java/releases/tag/v${finalAttrs.version}";
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];

```suggestion
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
```
The file is a normal executable
