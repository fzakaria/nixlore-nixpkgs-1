From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bugstalker: init at 0.1.4
Date: Tue, 30 Apr 2024 09:12:03 +0000
Message-ID: <306479.rc1584419159@nixpkgs.nixlore.dev>
In-Reply-To: <306479.rc1580855452@nixpkgs.nixlore.dev>
References: <306479@nixpkgs.nixlore.dev> <306479.rc1580855452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306479#discussion_r1584419159
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugstalker/package.nix b/pkgs/by-name/bu/bugstalker/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  cargoHash = "sha256-kp0GZ0cM57BMpH/8lhxevnBuJhUSH0rtxP4B/9fXYiU=";
> +
> +  buildInputs = [ libunwind ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  doCheck = false;

Many tests fail in the sandbox, even though they pass without a problem in a normal development environment. I haven't managed to work out how to inspect what is going on in the sandbox interactively, so the iteration time of almost 3 minutes makes it prohibitively expensive to get much more insight into it.

The errors all amount to "file not found" without giving any hint as to what file was not found. I suspect they are source files in the `examples` directory. Without an interactive means of working in the sandbox, I haven't managed to figure out how this might be remedied.
