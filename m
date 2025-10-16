From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Oct 2025 14:04:35 +0000
Message-ID: <373790.rc2436060641@nixpkgs.nixlore.dev>
In-Reply-To: <373790.rc2435946377@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev> <373790.rc2435946377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#discussion_r2436060641
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bubblejail/package.nix b/pkgs/by-name/bu/bubblejail/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    tag = version;
> +    hash = "sha256-zQuNS26FgQpjVmjzNjw/tHP/H2rs53jqNlYZR3kqfzU=";
> +  };
> +
> +  patches = [
> +    ../../../development/python-modules/bubblejail/scan-store.patch
> +    ../../../development/python-modules/bubblejail/env-python.patch
> +    ../../../development/python-modules/bubblejail/meson-options.patch

i think i might be why this was done but having too packages which essentially the same does not seem like the solution. it seems that the only problem with the python package currently in pkgs/development/python-modules is that the executable does not have access to its python dependencies.
