From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tideways-cli: init at 1.2.2
Date: Sat, 26 Oct 2024 07:04:41 +0000
Message-ID: <351192.rc1817704038@nixpkgs.nixlore.dev>
In-Reply-To: <351192.rc1817266159@nixpkgs.nixlore.dev>
References: <351192@nixpkgs.nixlore.dev> <351192.rc1817266159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351192#discussion_r1817704038
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tideways-cli/package.nix b/pkgs/by-name/ti/tideways-cli/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      --zsh <($out/bin/tideways completion zsh) \
> +      --fish <($out/bin/tideways completion fish)
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    sources = {

otherwise the `common-updater-scripts` cannot find it.

```
error: attribute 'sources' in selection path 'tideways-cli.sources.x86_64-linux.drvAttrs.outputHash' not found
update-source-version: error: Couldn't evaluate old source hash from 'tideways-cli.sources.x86_64-linux'!
```
