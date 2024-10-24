From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 07:19:00 +0000
Message-ID: <350736.rc1814406943@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814226977@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814226977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814406943
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +      done
> +    done
> +  '';
> +
> +  # TODO: The OpenJDK 8 derivation got this wrong.
> +  disallowedReferences = [
> +    (if atLeast11 then jdk-bootstrap' else jdk-bootstrap)
> +  ];

I changed it to be like this because the OpenJDK 8 derivation incorrectly lists the non‐overridden bootstrap JDK here, making it quite useless, but affecting the derivation hash. I’ve removed the override from the function header for now so that this can correctly match the original derivation and avoid the rebuilds.
