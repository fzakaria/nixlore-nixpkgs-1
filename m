From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frida-python: support aarch64-{darwin,linux}, x86_64-darwin
Date: Sat, 15 Feb 2025 06:49:55 +0000
Message-ID: <371232.rc1957055216@nixpkgs.nixlore.dev>
In-Reply-To: <371232.patch.ce76a6c4f73e@nixpkgs.nixlore.dev>
References: <371232@nixpkgs.nixlore.dev> <371232.patch.ce76a6c4f73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371232#discussion_r1957055216
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -3,7 +3,20 @@
> [...]
> +      x86_64-linux = {
> +        hash = "sha256-+2P+Be7xDWBHesqcGupt6gGdUmda0zIp8HkyJqzGgio=";
> +        platform = "manylinux1_x86_64";
> +      };
> +    }
> +    .${builtins.currentSystem};
> +in
>  buildPythonPackage rec {

could you help us remove the `rec`? `rec` expression is a anti-pattern and should be avoid, refers to [best practices](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec)
