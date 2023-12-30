From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] templ: init at 0.2.476
Date: Sat, 30 Dec 2023 02:04:10 +0000
Message-ID: <275851.rc1438457646@nixpkgs.nixlore.dev>
In-Reply-To: <275851.patch.db43374d324c@nixpkgs.nixlore.dev>
References: <275851@nixpkgs.nixlore.dev> <275851.patch.db43374d324c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275851#discussion_r1438457646
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/templ/default.nix b/pkgs/development/tools/templ/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  subPackages = [ "cmd/templ" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  flags = [
> +    "-trimpath"
> +  ];

trimpath is added by buildGoModule [by default](https://github.com/NixOS/nixpkgs/blob/a1422a7f8f12b68e307b92b7daa254f412e9ff96/pkgs/build-support/go/module.nix#L154), this can be removed.
