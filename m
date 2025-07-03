From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 03 Jul 2025 21:17:49 +0000
Message-ID: <365057.rc2183766111@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2173902542@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2173902542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2183766111
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -83,6 +83,48 @@ let
> [...]
> +          else
> +            "libcxxrt";
> +
> +        unwindlib =
> +          if final.useLLVM || final.useArocc || final.useZig then
> +            "libunwind"
> +          else if final.isDarwin then
> +            "libunwind-darwin-host"

Renamed
