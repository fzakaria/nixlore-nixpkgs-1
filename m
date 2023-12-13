From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feather: 2.5.2 -> 2.6.1; bc-ur: init at 0.3.0
Date: Wed, 13 Dec 2023 10:37:52 +0000
Message-ID: <273854.rc1425166142@nixpkgs.nixlore.dev>
In-Reply-To: <273854.rc1425162860@nixpkgs.nixlore.dev>
References: <273854@nixpkgs.nixlore.dev> <273854.rc1425162860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273854#discussion_r1425166142
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bc-ur/package.nix b/pkgs/by-name/bc/bc-ur/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "BlockchainCommons";
> +    repo = "bc-ur";
> +    rev = finalAttrs.version;
> +    hash = "sha256-j7nmAZH1OL7R5H3jqQomg7kwPOvIHMqrfSk7mq/f7Cg=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

Otherwise it doesn't build, Makefile passes nonexistent flags to compiler, some imports are straight up missing.
This patch comes from Feather itself and fixes basically everything above + adds building through CMake instead of their custom Makefiles
