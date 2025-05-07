From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcld: init at 0.40.0
Date: Wed, 07 May 2025 17:33:08 +0000
Message-ID: <404991.rc2078140061@nixpkgs.nixlore.dev>
In-Reply-To: <404991.patch.6212420849ef@nixpkgs.nixlore.dev>
References: <404991@nixpkgs.nixlore.dev> <404991.patch.6212420849ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404991#discussion_r2078140061
X-GitHub-Login: jkachmar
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

I didn't spend too much time trying to minimize what was failing
