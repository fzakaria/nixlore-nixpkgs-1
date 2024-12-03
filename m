From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Tue, 03 Dec 2024 22:06:40 +0000
Message-ID: <360310.rc1868427746@nixpkgs.nixlore.dev>
In-Reply-To: <360310.r2476835558@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.r2476835558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1868427746
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -1,40 +1,45 @@
> [...]
> +    );
> +  };
> +
> +  overriddenPython = python.override {
> +    self = overriddenPython;
> +    inherit packageOverrides;
> +  };
> +in

`angr` is a package and not an application. We agreed that overriding `unicorn` is the last resort as overriding module inside pythonPackages is a tricky thing because there are side effects.

The override should be a simple as possible (like the one we used in the [past](https://github.com/NixOS/nixpkgs/commit/e11030af6e7ea135291ebe151879bd1259e2ba73)).
