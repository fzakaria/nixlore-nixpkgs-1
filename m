From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jaxlib: fetchAttrs reproducibility
Date: Mon, 01 Jul 2024 08:39:08 +0000
Message-ID: <323681.rc1660683189@nixpkgs.nixlore.dev>
In-Reply-To: <323681.rc1660344283@nixpkgs.nixlore.dev>
References: <323681@nixpkgs.nixlore.dev> <323681.rc1660344283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323681#discussion_r1660683189
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -374,13 +374,20 @@ let
> [...]
> +              x86_64-linux = "";
> +              aarch64-linux = "";
>              }
>          ).${effectiveStdenv.system} or (throw "jaxlib: unsupported system: ${effectiveStdenv.system}");
> +
> +        # Non-reproducible fetch https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2184940546
> +        preInstall = ''
> +          cat << \EOF > "$bazelOut/external/go_sdk/versions.json"

Not sure we can do that to all of `$bazelOut/`, but at least to `$bazelOut/external/go_sdk`? Ideally, I suppose, we'd only leave the bare minimum unmasked, but let's start small:)
