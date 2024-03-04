From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Mon, 04 Mar 2024 19:36:01 +0000
Message-ID: <279891.rc1511698013@nixpkgs.nixlore.dev>
In-Reply-To: <279891.rc1506763663@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.rc1506763663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1511698013
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --bash <($out/bin/rosa completion bash) \
> +      --fish <($out/bin/rosa completion fish) \
> +      --zsh <($out/bin/rosa completion zsh)
> +  '';
> +
> +  preCheck = ''
> +    ln -s $GOPATH/bin/rosa rosa
> +  '';

That is something I copied from a related package 
https://github.com/NixOS/nixpkgs/blob/95002f7df788ca7b89fb16cd5241345c33839035/pkgs/applications/networking/cluster/ocm/default.nix#L22-L24
without really knowing why it was needed or even if this new package needed it. Looks like it does not. Lesson learned :)
removed in 1839dd30e1d5
