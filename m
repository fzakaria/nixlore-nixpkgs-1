From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collector: init at 1.0.1
Date: Mon, 15 Jul 2024 16:08:50 +0000
Message-ID: <324165.rc1678078475@nixpkgs.nixlore.dev>
In-Reply-To: <324165.patch.55a0e8417b4c@nixpkgs.nixlore.dev>
References: <324165@nixpkgs.nixlore.dev> <324165.patch.55a0e8417b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324165#discussion_r1678078475
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collector/package.nix b/pkgs/by-name/co/collector/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  buildInputs = [
> +    gtk4
> +    libadwaita
> +    gobject-introspection
> +    (python3.withPackages (ps: with ps; [ pillow requests pygobject3 ]))
> +  ];
> +

Since there are no tags in the repo, it might be beneficial to fetch the latest commits all the time and there is a updateScript.

```suggestion
  passthru.updateScript = unstableGitUpdater {
    hardcodeZeroVersion = true;
  };

```
