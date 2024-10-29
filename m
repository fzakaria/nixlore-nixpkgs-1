From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-intro-and-ref: init at 0.0-unstable-2024-08-31
Date: Tue, 29 Oct 2024 10:39:45 +0000
Message-ID: <349765.rc1820551550@nixpkgs.nixlore.dev>
In-Reply-To: <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
References: <349765@nixpkgs.nixlore.dev> <349765.patch.4a78c0e98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349765#discussion_r1820551550
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +        c.html.d \
> +        c.txt
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };

`nix-update-script` does not work on my machine.  However, this works:
```suggestion
  passthru.updateScript = unstableGitUpdater { url = "https://git.savannah.nongnu.org/git/c-intro-and-ref.git"; };
```

We can remove the `url = ...` once https://github.com/NixOS/nixpkgs/pull/352067 is merged.
