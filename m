From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: only depend on one nix version
Date: Tue, 05 Nov 2024 09:54:36 +0000
Message-ID: <353776.rc1829055701@nixpkgs.nixlore.dev>
In-Reply-To: <353776.patch.e3c59b5a49ce@nixpkgs.nixlore.dev>
References: <353776@nixpkgs.nixlore.dev> <353776.patch.e3c59b5a49ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353776#discussion_r1829055701
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/colmena/default.nix b/pkgs/tools/admin/colmena/default.nix
> @@ -20,14 +20,22 @@ rustPlatform.buildRustPackage rec {
> [...]
>      installShellCompletion --cmd colmena \
>        --bash <($out/bin/colmena gen-completions bash) \
>        --zsh <($out/bin/colmena gen-completions zsh) \
>        --fish <($out/bin/colmena gen-completions fish)
> 
>      wrapProgram $out/bin/colmena \
> -      --prefix PATH ":" "${lib.makeBinPath [ nixVersions.nix_2_18 ]}"
> +      --prefix PATH ":" "${lib.makeBinPath [ nix ]}"

```suggestion
      --prefix PATH ":" "${lib.makeBinPath [ nixVersions.nix_2_24 ]}"
```

Apparently upto 2.24 is compatible, so just set it to that?
