From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: init at 3.38.0
Date: Wed, 16 Oct 2024 08:19:15 +0000
Message-ID: <348717.rc1802592221@nixpkgs.nixlore.dev>
In-Reply-To: <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
References: <348717@nixpkgs.nixlore.dev> <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348717#discussion_r1802592221
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd alist \
> +      --bash <($out/bin/alist completion bash) \
> +      --fish <($out/bin/alist completion fish) \
> +      --zsh <($out/bin/alist completion zsh)
> +  '';
> +
> +  passthru.tests = {

If you add `passthru.updateScript`, then the @r-ryantm bot will open update PRs for you to test and even merge.

However, since `web` is used, no existing update scripts can handle it.  You have to write a custom update script if you want to add one.
