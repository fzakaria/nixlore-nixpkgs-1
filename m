From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-evtag: init at 2022.1
Date: Thu, 09 Jan 2025 11:51:11 +0000
Message-ID: <372317.rc1908647277@nixpkgs.nixlore.dev>
In-Reply-To: <372317.patch.adeea29b368b@nixpkgs.nixlore.dev>
References: <372317@nixpkgs.nixlore.dev> <372317.patch.adeea29b368b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372317#discussion_r1908647277
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-evtag/package.nix b/pkgs/by-name/gi/git-evtag/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    docbook-xsl-nons
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    libgit2
> +  ];
> +

```suggestion

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };

```
