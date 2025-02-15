From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sat, 15 Feb 2025 06:49:05 +0000
Message-ID: <371232.rc1957055076@nixpkgs.nixlore.dev>
In-Reply-To: <371232.patch.ce76a6c4f73e@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev> <371232.patch.ce76a6c4f73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#discussion_r1957055076
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -3,7 +3,20 @@
> [...]
> +        platform = "macosx_11_0_arm64";
> +      };
> +      x86_64-linux = {
> +        hash = "sha256-+2P+Be7xDWBHesqcGupt6gGdUmda0zIp8HkyJqzGgio=";
> +        platform = "manylinux1_x86_64";
> +      };
> +    }
> +    .${builtins.currentSystem};

`builtins.currentSystem` may not be compatible with cross-compilation. Try using `stdenvNoCC.hostPlatform.system` instead. See the following example for reference.

https://github.com/NixOS/nixpkgs/blob/866edf51b8f5b69a3ea648a489ff0c6a0bbd0bab/pkgs/by-name/db/dbeaver-bin/package.nix#L24-L37
