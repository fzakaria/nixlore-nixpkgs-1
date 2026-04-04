From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmfdec: init at unstable
Date: Sat, 04 Apr 2026 15:28:38 +0000
Message-ID: <423079.rc3035701766@nixpkgs.nixlore.dev>
In-Reply-To: <423079.patch.fc9b8fb8db92@nixpkgs.nixlore.dev>
References: <423079@nixpkgs.nixlore.dev> <423079.patch.fc9b8fb8db92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423079#discussion_r3035701766
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmfdec/package.nix b/pkgs/by-name/bm/bmfdec/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-6qQS6SpLiRzCt02RyGYZUDjt/CNp8DoCH/RG89GX/dE=";
> +  };
> +
> +  installPhase = ''
> +    find . \
> +      -type f -executable \
> +      -exec install -D {} $out/bin/{} \;
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D bmfdec bmfparse bmf2mof -t $out/bin
    runHook postInstall
  '';
```
1. phases should remain adjustable with hooks
2. `install` already can install multiple files in one line
