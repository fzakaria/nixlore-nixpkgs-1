From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Wed, 12 Mar 2025 14:05:01 +0000
Message-ID: <387294.rc1991577486@nixpkgs.nixlore.dev>
In-Reply-To: <387294.patch.506d38b43275@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev> <387294.patch.506d38b43275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#discussion_r1991577486
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -182,7 +185,7 @@ in
>      # build/args/all.gn
>      is_electron_build = true;
>      root_extra_deps = [ "//electron" ];
> -    node_module_version = info.modules;
> +    node_module_version = lib.toInt info.modules;

I find it a bit funny that you opted to use `lib.toInt` here. But not in a discouraging way. Feel free to do whatever floats you boat. Also, I am no longer involved in maintaining electron.
And not wanting to touch the update script feels like a common pattern. Especially because this is returned as a string by the releases API.

Rather, because I find the chain of function invocations funny:

`builtins.fromJSON` reads it as string -> `lib.toInt` -> `if lib.isInt value` -> `toString` (instead of `mkGnString` if it would already be a string):

https://github.com/NixOS/nixpkgs/blob/71d3a69606c4600e7d6b59c0d5af2071d4f01f2c/pkgs/applications/networking/browsers/chromium/common.nix#L130-L151
