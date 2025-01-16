From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Thu, 16 Jan 2025 21:50:28 +0000
Message-ID: <363626.rc1919277650@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1919277650
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/gui.nix b/pkgs/by-name/mu/multipass/gui.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  preBuild = ''
> +    mkdir -p lib/generated
> +
> +    # Generate the Dart gRPC code for the Multipass GUI.
> +    protoc \
> +      --plugin=protoc-gen-dart=${lib.getExe protoc-gen-dart} \

I think as it is, this is broken for cross-compilation? And needs to use either:

* `$(which protoc-gen-dart)` in the shell to look up the `nativeBuildInputs`.
* `${lib.getExe buildPackages.protoc-gen-dart}` in Nix to correctly use a build package, not a host package.
