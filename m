From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-editor: init at 0.3.0
Date: Fri, 06 Sep 2024 19:30:22 +0000
Message-ID: <340033.rc1747622480@nixpkgs.nixlore.dev>
In-Reply-To: <340033.rc1747179691@nixpkgs.nixlore.dev>
References: <340033@nixpkgs.nixlore.dev> <340033.rc1747179691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340033#discussion_r1747622480
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-editor/package.nix b/pkgs/by-name/ni/nix-editor/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-Ne9NG7x45a8aJyAN+yYWbr/6mQHBVVkwZZ72EZHHRqw=";
> +  };
> +
> +  cargoHash = "sha256-ZWSLW+mFT+Qls2GeVPamispL8ObieXT4tDc1Go5cjL4=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.Security ];
> +
> +  meta = with lib; {

I am confused whats the correct convention now. I know `with` is an antipattern, but it seems it is okay for meta?
grepping in pkgs/by-name for `meta = with lib;` yields 2.1k where `meta = {` yields 1.7k results.
Whats the way to go ?
