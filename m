From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 10:00:51 +0000
Message-ID: <368726.rc1898883862@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898877540@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898877540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898883862
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,153 +1,226 @@
> [...]
> +  withAdwaita ? true,
>  }:
> +
> +# https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/src/apprt.zig#L59-L83
> +assert lib.assertOneOf "appRuntime" appRuntime [
> +  "glfw"
> +  "gtk"
> +  "none"

To reiterate: GLFW is ***never*** intended to be used in production, ever. It will not be anything close to either GTK/macOS and no work would be done to make it so. Therefore, I don't think it should be exposed to users.
