From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 1.0.0-beta.4 -> 1.0.0
Date: Mon, 09 Dec 2024 22:19:09 +0000
Message-ID: <363649.rc1876843317@nixpkgs.nixlore.dev>
In-Reply-To: <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
References: <363649@nixpkgs.nixlore.dev> <363649.patch.12683c7c0606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363649#discussion_r1876843317
X-GitHub-Login: getchoo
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

```suggestion
  postInstall = ''
    let
      himalaya = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/himalaya";
    in lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
    mkdir -p $out/share/{applications,completions,man}
    cp assets/himalaya.desktop "$out"/share/applications/
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    ${himalaya} man "$out"/share/man
  '' + lib.optionalString installManPages ''
    installManPage "$out"/share/man/*
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    ${himalaya} completion bash > "$out"/share/completions/himalaya.bash
    ${himalaya} completion elvish > "$out"/share/completions/himalaya.elvish
    ${himalaya} completion fish > "$out"/share/completions/himalaya.fish
    ${himalaya} completion powershell > "$out"/share/completions/himalaya.powershell
    ${himalaya} completion zsh > "$out"/share/completions/himalaya.zsh
```

We can be a bit more cross compile friendly here. I'd also recommend using [`installShellCompletion`](https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installshellcompletion)
