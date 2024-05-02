From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artalk: init at 2.8.6
Date: Thu, 02 May 2024 23:25:05 +0000
Message-ID: <308423.rc1588523504@nixpkgs.nixlore.dev>
In-Reply-To: <308423.patch.401600913705@nixpkgs.nixlore.dev>
References: <308423@nixpkgs.nixlore.dev> <308423.patch.401600913705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308423#discussion_r1588523504
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = artalk;
> +      command = "${artalk}/bin/Artalk --version";
> +    };
> +  };
> +
> +  meta = with lib; {

Please set `meta.mainProgram` to `"Artalk"`.
Among other things, this makes `testers.testVersion` run the correct command by itself, so you can remove the explicit command call.
