From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 24 Mar 2025 01:10:07 +0000
Message-ID: <365057.rc2009331925@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2009317531@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2009317531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2009331925
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -76,6 +77,44 @@ let
> [...]
> +      cxxlib =
> +        /**/ if final.useLLVM || final.useArocc || final.useZig || final.isDarwin then "libcxx"
> +        else "libstdcxx";
> +
> +      unwinderlib =
> +        /**/ if final.useLLVM || final.useArocc || final.useZig then "libunwind"
> +        else if final.isDarwin then "libunwind-system"
> +        else "libgcc_s";

Yeah, I think @Ericson2314 would know? However, he can be busy and difficult to get ahold of sometimes. If he can clarify like before the end of the week then I think we can go from there but if it's longer than a week then follow up PR's can fix it.
