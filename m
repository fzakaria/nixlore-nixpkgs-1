From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tmux-sessionizer: 0.2.3 -> 0.3.0
Date: Sat, 23 Dec 2023 20:28:15 +0000
Message-ID: <276032.rc1435698419@nixpkgs.nixlore.dev>
In-Reply-To: <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev> <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032#discussion_r1435698419
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -5,20 +5,32 @@
> [...]
>  
> -  cargoHash = "sha256-Jq4wpSKo5kq6xSr/qRPlMy9QREUHQ33oQgXrvKi25lM=";
> +  cargoHash = "sha256-lZi72OJ+AnnLxf/zxwAERfy1oW8dE8bGF8hFwwrUXqE=";
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = tmux-sessionizer;
> +    command = "${mainProgram} --version";
> +    inherit version;

I think both of these are unneeded. The version automatically gets pulled from the package, and `mainProgram --version` is the default invocation

https://github.com/NixOS/nixpkgs/blob/32bc4a1b232a39fe3ad06a4cb7209ef92bd13ce9/pkgs/build-support/testers/default.nix#L58-L62
