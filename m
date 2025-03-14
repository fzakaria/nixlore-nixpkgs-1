From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copywrite: init at 0.19.0
Date: Fri, 14 Mar 2025 02:33:52 +0000
Message-ID: <349654.rc1994582685@nixpkgs.nixlore.dev>
In-Reply-To: <349654.patch.613babf6a65d@nixpkgs.nixlore.dev>
References: <349654@nixpkgs.nixlore.dev> <349654.patch.613babf6a65d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349654#discussion_r1994582685
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    installShellCompletion copywrite.{bash,zsh,fish}
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = copywrite;
> +    command = "copywrite --version";
> +    version = "${version}-${shortCommitHash}";
> +  };

also, this should have been `versionCheckHook` so that it runs at build time.
