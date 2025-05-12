From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcld: init at 0.40.0
Date: Mon, 12 May 2025 18:17:59 +0000
Message-ID: <404991.rc2085207440@nixpkgs.nixlore.dev>
In-Reply-To: <404991.rc2078140061@nixpkgs.nixlore.dev>
References: <404991@nixpkgs.nixlore.dev> <404991.rc2078140061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404991#discussion_r2085207440
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  # FIXME: Remove after https://github.com/temporalio/tcld/pull/447 lands.
> +  patches = [ ./compgen.patch ];
> +
> +  # NOTE: Some tests appear to require (local only?) network access, which
> +  # doesn't work in the sandbox.
> +  doCheck = false;

You want `__darwinAllowLocalNetworking` if it's just a macOS problem and then you may be able to remove this.

I believe there's a way to exclude tests also; iirc I've seen it on the forgejo package.
