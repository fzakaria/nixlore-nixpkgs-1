From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 07:17:45 +0000
Message-ID: <350736.rc1814405253@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814196926@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814196926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814405253
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +    # This probably shouldn’t apply to OpenJDK 21; see
> +    # b7e68243306833845cbf92e2ea1e0cf782481a51 which removed it for
> +    # versions 15 through 20.
> +    ++ lib.optional (
> +      (featureVersion == "11" || featureVersion == "21") && stdenv.hostPlatform.isx86_64
> +    ) "--with-jvm-features=zgc"
> +    ++ lib.optional headless (if atLeast11 then "--enable-headless-only" else "--disable-headful")
> +    ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx}";

Flag lists are ordered. However, most of the complexity here is not related to ordering; I believe only the devendoring flags are due to that. I plan to do a major clean‐up of this derivation for the 25.05 cycle and will rationalize this then.
