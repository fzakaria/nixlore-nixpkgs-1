From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 03 Jul 2025 21:18:53 +0000
Message-ID: <365057.rc2183767204@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2173901993@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2173901993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2183767204
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -83,6 +83,48 @@ let
> [...]
> +
> +        cxxrtlib =
> +          if final.useLLVM || final.useArocc || final.useZig || final.isDarwin then
> +            "libcxxabi"
> +          else if final.isLinux then
> +            "libsupc++"
> +          else
> +            "libcxxrt";

I've switched to replace `++` with `xx`. The idea behind using `xx` is then it's a bit nicer to interact with directly since you don't have to wrap in a string if it is an attribute name.
