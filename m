From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 09:43:02 +0000
Message-ID: <368726.rc1898881979@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898877540@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898877540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898881979
X-GitHub-Login: getchoo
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

GTK is the default on Linux already, and "none" is the default on MacOS (where we don't really need to do anything)

GLFW currently builds fine, but it errors on init. I don't see much harm in enumerating it here though, as hopefully we can get it to work eventually
