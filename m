From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Mon, 12 Aug 2024 18:38:37 +0000
Message-ID: <332592.rc1714220685@nixpkgs.nixlore.dev>
In-Reply-To: <332592.patch.59cd5ef4eca2@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev> <332592.patch.59cd5ef4eca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#discussion_r1714220685
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +  postInstall = ''
> +    wrapProgram $out/bin/git-gamble \
> +      --prefix PATH : "${lib.makeBinPath [ git ]}"

i wonder which is better between `git` and `gitMinimal` ?
