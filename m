From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 03:40:21 +0000
Message-ID: <350736.rc1814193983@nixpkgs.nixlore.dev>
In-Reply-To: <350736.patch.bb161ee13880@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.patch.bb161ee13880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814193983
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +  jdk-bootstrap' = jdk-bootstrap.override {
> +    # when building a headless jdk, also bootstrap it with a headless jdk
> +    gtkSupport = !headless;
> +  };
> +in
> +
> +assert lib.assertMsg (lib.pathExists sourceFile)
> +  "OpenJDK ${featureVersion} is not a supported version";

If attempting to build an unsupported version, does it run into this assert, or does it error in the header due to a missing attribute for the bootstrap JDK?
