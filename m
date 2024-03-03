From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Sun, 03 Mar 2024 23:09:54 +0000
Message-ID: <290513.rc1510422370@nixpkgs.nixlore.dev>
In-Reply-To: <290513.rc1510422026@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.rc1510422026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1510422370
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make prefix=$out install
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater {};

Actually, that's something that should be reported upstream, as that's against best practice and causes more work for everyone else.
