From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: init at 0.3.2-rc.0
Date: Tue, 25 Jun 2024 09:27:58 +0000
Message-ID: <316309.rc1652350847@nixpkgs.nixlore.dev>
In-Reply-To: <316309.rc1632436318@nixpkgs.nixlore.dev>
References: <316309@nixpkgs.nixlore.dev> <316309.rc1632436318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316309#discussion_r1652350847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +  FEDIMINT_BUILD_FORCE_GIT_HASH = "0000000000000000000000000000000000000000";
> +
> +  # currently broken, will require some upstream fixes
> +  doCheck = false;
> +
> +  meta = with lib; {

That issue is mainly about using with lib over the entire file. Using it small scoped like this is fine but both variants are fine.
