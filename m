From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hof: init at 0.6.9-beta.1
Date: Sat, 18 Nov 2023 10:32:13 +0000
Message-ID: <263683.rc1398185051@nixpkgs.nixlore.dev>
In-Reply-To: <263683.patch.f4131a43fa19@nixpkgs.nixlore.dev>
References: <263683@nixpkgs.nixlore.dev> <263683.patch.f4131a43fa19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263683#discussion_r1398185051
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorHash = "sha256-cDUcYwcxPn+9TEP5lhVJXofijCZX94Is+Qt41PqUgjI=";
> +
> +  subPackages = [ "./cmd/hof/main.go" ];
> +
> +  postInstall = ''
> +    mv $out/bin/main $out/bin/hof
> +  '';

```suggestion
  postInstall = ''
    mv $out/bin/main $out/bin/hof
    local INSTALL="$out/bin/hof"
    installShellCompletion --cmd hof \
      --bash <($out/bin/hof completion bash) \
      --fish <($out/bin/hof completion fish) \
      --zsh <($out/bin/hof completion zsh)
  '';
```
hof supports a bunch of completions so we should add them to the package.
