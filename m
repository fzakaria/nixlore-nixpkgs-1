From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Mon, 13 May 2024 12:07:47 +0000
Message-ID: <290513.rc1598363652@nixpkgs.nixlore.dev>
In-Reply-To: <290513.rc1510422026@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.rc1510422026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1598363652
X-GitHub-Login: kiike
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

It was eventually [pushed](https://github.com/tomhrr/cosh/commit/90f29aa1555f081fa8e7aa0cba1da13f40184255) just a couple of days after. @sikmir, would you like to work more on this? I could give it a go otherwise.
