From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Tue, 10 Dec 2024 08:42:13 +0000
Message-ID: <363649.rc1877598892@nixpkgs.nixlore.dev>
In-Reply-To: <363649.rc1876843317@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev> <363649.rc1876843317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#discussion_r1877598892
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
> @@ -3,65 +3,71 @@
> [...]
> +  '' + lib.optionalString installManPages ''
> +    installManPage "$out"/share/man/*
> +  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    "$out"/bin/himalaya completion bash > "$out"/share/completions/himalaya.bash
> +    "$out"/bin/himalaya completion elvish > "$out"/share/completions/himalaya.elvish
> +    "$out"/bin/himalaya completion fish > "$out"/share/completions/himalaya.fish
> +    "$out"/bin/himalaya completion powershell > "$out"/share/completions/himalaya.powershell
> +    "$out"/bin/himalaya completion zsh > "$out"/share/completions/himalaya.zsh

`installShellCompletion` was already used at the bottom of `postInstall`. I adjusted the code with emulator.
