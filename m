From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Wed, 16 Jul 2025 14:15:09 +0000
Message-ID: <422670.rc2210568985@nixpkgs.nixlore.dev>
In-Reply-To: <422670.patch.020ec9e45c9a@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.patch.020ec9e45c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2210568985
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
> @@ -1,40 +1,57 @@
> [...]
> +  ];
> 
> -    sed -e 's|\<git |${git}/bin/git |g' \
> -        -e 's|\<basename |${coreutils}/bin/basename |g' \
> -        -i "$out/bin/gibo"
> -    sed -e 's|\<find |${findutils}/bin/find |g' \
> -        -i "$out/share/bash-completion/completions/gibo-completion.bash"
> +  postInstall = ''

I think this should be, emphasis on the `optionalString` part.
```nix
postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
    let
      emulator = stdenv.hostPlatform.emulator buildPackages;
    in
    ''
      installShellCompletion --cmd gibo \
        --bash <(${emulator} $out/bin/gibo completion bash) \
        --fish <(${emulator} $out/bin/gibo completion fish) \
        --zsh <(${emulator} $out/bin/gibo completion zsh)
    ''
  );
  ```
