From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] chart-releaser: init at v1.6.1
Date: Tue, 21 May 2024 18:29:18 +0000
Message-ID: <313376.rc1608764630@nixpkgs.nixlore.dev>
In-Reply-To: <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev> <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376#discussion_r1608764630
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd cr \
> +      --bash <($out/bin/ct completion bash) \
> +      --zsh <($out/bin/ct completion zsh) \
> +      --fish <($out/bin/ct completion fish) \

> /nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 114: /nix/store/asvv4qv70amf2bd4wfqi2z8j8qih6n3m-chart-releaser-1.6.1/bin/ct: No such file or directory
/nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 114: /nix/store/asvv4qv70amf2bd4wfqi2z8j8qih6n3m-chart-releaser-1.6.1/bin/ct: No such file or directory
/nix/store/wq046wv3s3h4m2n9ak3j534di2pzra93-stdenv-linux/setup: line 114: /nix/store/asvv4qv70amf2bd4wfqi2z8j8qih6n3m-chart-releaser-1.6.1/bin/ct: No such file or directory
```suggestion
    installShellCompletion --cmd cr \
      --bash <($out/bin/cr completion bash) \
      --zsh <($out/bin/cr completion zsh) \
      --fish <($out/bin/cr completion fish) \
```
