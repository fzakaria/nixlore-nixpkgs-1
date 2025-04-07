From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ygot: init at 0.30.0
Date: Mon, 07 Apr 2025 18:39:46 +0000
Message-ID: <396432.rc2031799316@nixpkgs.nixlore.dev>
In-Reply-To: <396432.patch.740cc14fade0@nixpkgs.nixlore.dev>
References: <396432@nixpkgs.nixlore.dev> <396432.patch.740cc14fade0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396432#discussion_r2031799316
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/ygot/package.nix b/pkgs/by-name/yg/ygot/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mv $out/bin/generator $out/bin/ygot_generator
> +    mv $out/bin/proto_generator $out/bin/ygot_proto_generator
> +
> +    $out/bin/gnmidiff completion bash > gnmidiff.bash
> +    $out/bin/gnmidiff completion zsh > gnmidiff.zsh
> +    $out/bin/gnmidiff completion fish > gnmidiff.fish
> +    installShellCompletion gnmidiff.{bash,zsh,fish}
> +  '';

```suggestion
  postInstall = ''
    # The normal binary names are far too generic
    mv $out/bin/generator $out/bin/ygot_generator
    mv $out/bin/proto_generator $out/bin/ygot_proto_generator
  ''
  + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
    let
      emulator = stdenv.hostPlatform.emulator buildPackages;
    in
    ''
      installShellCompletion --cmd gnmidiff \
        --bash <(${emulator} $out/bin/gnmidiff completion bash) \
        --zsh <(${emulator} $out/bin/gnmidiff completion zsh) \
        --fish <(${emulator} $out/bin/gnmidiff completion fish)
    ''
  );
```
