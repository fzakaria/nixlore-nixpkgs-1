From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Mon, 09 Dec 2024 23:00:17 +0000
Message-ID: <363556.rc1876880523@nixpkgs.nixlore.dev>
In-Reply-To: <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1876880523
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  requiredSystemFeatures = [ "big-parallel" ]; # fat LTO requires ~3.4GB RAM
> +
> +  meta = with lib; {
> +    description = "Terminal interface for large language models (LLMs)";
> +    homepage = "https://github.com/pythops/tenere";
> +    platforms = [ "x86_64-linux" ];

Are there any specific reasons this is x86_64-linux only? It may be better to leave this unset (and let `buildRustPackage` give it a nice default) and use [badPlatforms](https://nixos.org/manual/nixpkgs/stable/#var-meta-badPlatforms) instead
