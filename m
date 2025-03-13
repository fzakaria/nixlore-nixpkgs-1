From: "alikindsys" <alikindsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Thu, 13 Mar 2025 22:26:11 +0000
Message-ID: <389089.rc1994377603@nixpkgs.nixlore.dev>
In-Reply-To: <389089.rc1993009024@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.rc1993009024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1994377603
X-GitHub-Login: alikindsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-zzCk6axISswfTAk7rRha5HFzIHQ0AjpAZyAWzH+Cn1s=";
> +  };
> +
> +  patches = [ ./fix-download-manager.patch ];
> +
> +  nativeBuildInputs = [
> +    clang

By the official [`build instructions`](https://github.com/etternagame/etterna/blob/master/Docs/Building.md#clang) `clang` was needed because crashpad requires clang, and since we're removing that (since it also requires python2) this dependency should be lifted.
