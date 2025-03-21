From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dstask: 0.26 -> 0.27 & shell completion
Date: Fri, 21 Mar 2025 23:01:50 +0000
Message-ID: <388299.rc2008456094@nixpkgs.nixlore.dev>
In-Reply-To: <388299.patch.2c66f43c6ae1@nixpkgs.nixlore.dev>
References: <388299@nixpkgs.nixlore.dev> <388299.patch.2c66f43c6ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388299#discussion_r2008456094
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
> @@ -1,29 +1,45 @@
> [...]
> +    # database.
> +    $out/bin/dstask | cat
> +
> +    installShellCompletion --cmd dstask \
> +      --bash <($out/bin/dstask bash-completion) \
> +      --fish <($out/bin/dstask fish-completion) \
> +      --zsh <($out/bin/dstask zsh-completion)
> +  '';

I believe this would break cross builds.
```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd dstask \
      --bash <($out/bin/dstask bash-completion) \
      --fish <($out/bin/dstask fish-completion) \
      --zsh <($out/bin/dstask zsh-completion)
  '';
```
