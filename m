From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Tue, 10 Dec 2024 15:19:43 +0000
Message-ID: <363626.rc1878300103@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1878300103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/gui.nix b/pkgs/by-name/mu/multipass/gui.nix
> @@ -0,0 +1,85 @@
> [...]
> +    mkdir -p lib/generated
> +
> +    # Generate the Dart gRPC code for the Multipass GUI.
> +    ${lib.getExe protobuf} \
> +      --plugin=protoc-gen-dart=${lib.getExe protoc-gen-dart} \
> +      --dart_out=grpc:lib/generated \
> +      -I ${multipass_src}/src/rpc \
> +      ${multipass_src}/src/rpc/multipass.proto \

Can't we use relative dirs?
