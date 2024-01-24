From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Wed, 24 Jan 2024 19:10:36 +0000
Message-ID: <271071.rc1465423288@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1465144143@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1465144143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1465423288
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -29,20 +26,19 @@
>  , ...
>  } @ args:
>  
> -assert (pname != null || version != null) -> (name == null && pname != null); # You must declare either a name or pname + version (preferred).
> +assert (!args ? pname || !args ? version) -> (args ? name); # You must provide name if pname or version (preferred) is missing.

the expression `!args ? pname || !args ? version` (equivalent to `!(args ? pname && args ? version)`) will be false if either pname or version is missing, so the comment as-is seems accurate to me.
