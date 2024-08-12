From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Mon, 12 Aug 2024 18:46:16 +0000
Message-ID: <332592.rc1714228687@nixpkgs.nixlore.dev>
In-Reply-To: <332592.rc1714220685@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev> <332592.rc1714220685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#discussion_r1714228687
X-GitHub-Login: afh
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

Looking at the [package definition of `gitMinimal`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L2145-L2150) I'd say it's a good choice to use here, unless git-gamble requires support for python, perl or pcre2 in git…
