From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 16:47:54 +0000
Message-ID: <371906.rc1983719475@nixpkgs.nixlore.dev>
In-Reply-To: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983719475
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    '';
> +    dontConfigure = true;
> +    dontCheckForBrokenSymlinks = true;
> +    dontInstall = false;
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    doCheck = false;
> +    dontCheck = true;

This doesn't look like you went through everything and considered whether things are needed or not.

Just *an example* is this: One of doCheck or dontCheck certainly doesn't exist / is not needed. If you copied this code from somewhere, it would be good to know from where - and then you'd need to double check whether things are needed here *and* at the source. If you didn't copy - then, how did you come up with this to make it work?
