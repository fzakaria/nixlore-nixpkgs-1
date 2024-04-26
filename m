From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 22:12:10 +0000
Message-ID: <301354.rc1581579686@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581197988@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581197988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581579686
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -428,6 +428,9 @@ in
>        # Disable tests because they use dejagnu, which fails to run.
>        libffi = super.libffi.override { doCheck = false; };
>  
> +      # Use libconvReal to break an infinite recursion. It will be dropped in the next stage.

Some of the tools built in stage 1 depend on libiconv (e.g., through `gettext`).
