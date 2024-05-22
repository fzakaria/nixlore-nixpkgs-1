From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Wed, 22 May 2024 12:21:19 +0000
Message-ID: <313490.rc1609851266@nixpkgs.nixlore.dev>
In-Reply-To: <313490.patch.f46a91f2d503@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.patch.f46a91f2d503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1609851266
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ./02-cargo-toml.patch
> +  ];
> +
> +  cargoHash = "sha256-ZPVvRulCXG81eTuL2oettUrrFWEmZk8VzD9YB+P+wVc=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustPlatform.bindgenHook

```suggestion
    rustPlatform.bindgenHook
    installShellFiles
```

Locally I noticed these log messages during the build:

```
writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/squoia-wot-fb11ecd97b1459ce/out/sq-wot.1
writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/squoia-wot-fb11ecd97b1459ce/out/sq-wot-authenticate.1
writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/squoia-wot-fb11ecd97b1459ce/out/sq-wot-lookup.1
writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/squoia-wot-fb11ecd97b1459ce/out/sq-wot-identify.1
writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/squoia-wot-fb11ecd97b1459ce/out/sq-wot-list.1
writing man page to /build/source/target/x86_64-unknown-linux-gnu/release/build/squoia-wot-fb11ecd97b1459ce/out/sq-wot-path.1
completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/relese/build/sequoia-wot-fb11ecd97b1459ce/out/sq-wot.bash"
completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/relese/build/sequoia-wot-fb11ecd97b1459ce/out/sq-wot.fish"
completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/relese/build/sequoia-wot-fb11ecd97b1459ce/out/_sq-wot"
completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/relese/build/sequoia-wot-fb11ecd97b1459ce/out/_sq-wot.ps1"
completion file is generated: "/build/source/target/x86_64-unknown-linux-gnu/relese/build/sequoia-wot-fb11ecd97b1459ce/out/sq-wot.elv"
```

Could you find a way to detect the paths to these files and install these? Maybe something like this (used in `sequoia-sq`) will work:

```nix
  env.ASSET_OUT_DIR = "/tmp/";

  postInstall = ''
    installManPage /tmp/man-pages/*.*
    installShellCompletion \
      --cmd sq \
      --bash /tmp/shell-completions/sq.bash \
      --fish /tmp/shell-completions/sq.fish \
      --zsh /tmp/shell-completions/_sq
  '';
```
