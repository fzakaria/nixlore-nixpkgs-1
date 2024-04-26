From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portablemc: init at 4.3.0
Date: Fri, 26 Apr 2024 11:25:23 +0000
Message-ID: <295652.rc1580892809@nixpkgs.nixlore.dev>
In-Reply-To: <295652.rc1580839376@nixpkgs.nixlore.dev>
References: <295652@nixpkgs.nixlore.dev> <295652.rc1580839376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295652#discussion_r1580892809
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portablemc/package.nix b/pkgs/by-name/po/portablemc/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --cmd portablemc \
> +        --bash <($out/bin/portablemc show completion bash) \
> +        --zsh <($out/bin/portablemc show completion zsh)
> +  '';
> +
> +  dontCheck = true; # Tests use networking

You're right, it looks like it didn't do anything.
Enabling testing is done by including the `pytestCheckHook`, which is obviously not here.
I added a comment about testing instead.
