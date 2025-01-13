From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Mon, 13 Jan 2025 21:39:00 +0000
Message-ID: <373562.rc1913839349@nixpkgs.nixlore.dev>
In-Reply-To: <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1913839349
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
> @@ -1,78 +1,104 @@
> [...]
> +  vendorHash = "sha256-Pw6UNT5YkDVz4HcH7b5LfOg+K3ohrBGPGB9wYGAQ9F4=";
> +  proxyVendor = true;
>  
> -  mesonFlags = [ (lib.mesonBool "build_types" true) ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.astalGjs=${astal.gjs}/share/astal/gjs"

BTW, because of this single line I wasted an entire day
