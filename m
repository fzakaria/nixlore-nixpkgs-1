From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ls: init at 0.4.0
Date: Sun, 27 Oct 2024 04:52:36 +0000
Message-ID: <351508.rc1817981484@nixpkgs.nixlore.dev>
In-Reply-To: <351508.patch.f8d40e267717@nixpkgs.nixlore.dev>
References: <351508@nixpkgs.nixlore.dev> <351508.patch.f8d40e267717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351508#discussion_r1817981484
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ls/package.nix b/pkgs/by-name/ri/rime-ls/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +let
> +  rimeDataDrv = symlinkJoin {
> +    name = "rime_ls-rime-data";
> +    paths = rimeDataPkgs;
> +  };
> +  librime' = librime.overrideAttrs (old: {
> +    postInstall = ''
> +      cp -r "${rimeDataDrv}/share/rime-data/." $out/share/rime-data

According to rime-ls's readme, there are two options to config the rime-data dir in runtime, `shared_data_dir` and `user_data_dir`. If they are set, ones copied here can work as well? 

Are rime-data copied to librime in dependencies really necessary? Because users can set their own `shared_data_dir` in config.
