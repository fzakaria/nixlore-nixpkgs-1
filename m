From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallust: 2.10.0 -> 3.0.0-beta
Date: Mon, 24 Jun 2024 04:09:48 +0000
Message-ID: <318687.rc1650308357@nixpkgs.nixlore.dev>
In-Reply-To: <318687.patch.31453d6d04fd@nixpkgs.nixlore.dev>
References: <318687@nixpkgs.nixlore.dev> <318687.patch.31453d6d04fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318687#discussion_r1650308357
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wallust/default.nix b/pkgs/applications/misc/wallust/default.nix
> @@ -17,10 +17,10 @@ rustPlatform.buildRustPackage {
> [...]
> -    hash = "sha256-0kPmr7/2uVncpCGVOeIkYlm2M0n9+ypVl7bQ9HnqLb4=";
> +    hash = "sha256-gGyxRdv2I/3TQWrTbUjlJGsaRv4SaNE+4Zo9LMWmxk8";
>    };
>  
> -  cargoHash = "sha256-p1NKEppBYLdCsTY7FHPzaGladLv5HqIVNJxSoFJOx50=";
> +  cargoHash = "sha256-dkHS8EOzmn5VLiKP3SMT0ZGAsk2wzvQeioG7NuGGUzA=";
>  
>    nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper installShellFiles ];

  postInstall = ''
    installManPage man/wallust*
    installShellCompletion --cmd wallust \
      --bash completions/wallust.bash \
      --zsh completions/_wallust \
      --fish completions/wallust.fish
  '';
```
