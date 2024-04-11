From: "lukaslihotzki" <lukaslihotzki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asahi-*: init
Date: Thu, 11 Apr 2024 19:33:07 +0000
Message-ID: <302205.rc1561548694@nixpkgs.nixlore.dev>
In-Reply-To: <302205.rc1556048474@nixpkgs.nixlore.dev>
References: <302205@nixpkgs.nixlore.dev> <302205.rc1556048474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302205#discussion_r1561548694
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asahi-bless/package.nix b/pkgs/by-name/as/asahi-bless/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoDepsName = pname;
> +
> +  meta = with lib; {
> +    description = "A tool to select active boot partition on ARM Macs";
> +    homepage = "https://crates.io/crates/asahi-bless";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lukaslihotzki ];
> +    mainProgram = "asahi-bless";

Thanks for the reminder to add `platforms`. I used `platforms.linux`, because these programs aren't aarch64-specific. I tested it with `boot.binfmt.emulatedSystems = [ "riscv64-linux" ];` and `nix-build $NIXPKGS -A pkgsCross.riscv64.asahi-nvram`, and the resulting binary works just fine.
