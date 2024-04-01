From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sysdig: 0.35.3 -> 0.36.0
Date: Mon, 01 Apr 2024 07:27:32 +0000
Message-ID: <300630.rc1546048511@nixpkgs.nixlore.dev>
In-Reply-To: <300630.patch.1a92639f290e@nixpkgs.nixlore.dev>
References: <300630@nixpkgs.nixlore.dev> <300630.patch.1a92639f290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300630#discussion_r1546048511
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -107,39 +114,37 @@ stdenv.mkDerivation rec {
> [...]
> +      "A tracepoint-based system tracing tool for Linux (with clients for other OSes)";
>      license = with licenses; [ asl20 gpl2 mit ];
> -    maintainers = [maintainers.raskin];
> -    platforms = ["x86_64-linux"] ++ platforms.darwin;
> -    broken = kernel != null && versionOlder kernel.version "4.14";
> +    maintainers = [ maintainers.raskin ];
> +    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
> +    broken = kernel != null && ((versionOlder kernel.version "4.14") || (kernel.isHardened && lib.lists.findSingle (x: x == kernel.version) false true [ "4.19" "5.4" "lqx" ]));

Is that working like I expect it/how can I ensure it the build output seems not to change (nixpkgs-review) if I mark it as broken?
