From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Fri, 20 Dec 2024 10:47:34 +0000
Message-ID: <357718.rc1893783805@nixpkgs.nixlore.dev>
In-Reply-To: <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1893783805
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    ''
> +    + lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
> +      installShellCompletion --cmd cloudquery \
> +        --bash <($out/bin/cloudquery completion bash) \
> +        --fish <($out/bin/cloudquery completion fish) \
> +        --zsh <($out/bin/cloudquery completion zsh)
> +    '';
> +

Currently the package doesn't build due to tests trying to download stuff, please disable them (https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1873291151). Feel free to change the wording of the comment.
```suggestion
  # requires network access, skipping individual tests doesn't seem to be an option in this case
  doCheck = false;
  
```
