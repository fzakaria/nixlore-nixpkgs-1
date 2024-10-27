From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ls: init at 0.4.0
Date: Sun, 27 Oct 2024 08:05:20 +0000
Message-ID: <351508.rc1818006332@nixpkgs.nixlore.dev>
In-Reply-To: <351508.rc1817981484@nixpkgs.nixlore.dev>
References: <351508@nixpkgs.nixlore.dev> <351508.rc1817981484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351508#discussion_r1818006332
X-GitHub-Login: definfo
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

> Are rime-data copied to librime in dependencies really necessary?

Copying rime-data into librime directory was actually a temporary workaround and is not strictly necessary.
I was thinking that `shared_data_dir` could be dealt within package definition, which simplified editor configurations :(

So should we set a pre-defined system directory (e.g., `/run/current-system/sw/...`) or leave it for users to configure themselves? I would like to hear any additional considerations or alternative solutions from you.
