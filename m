From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt-shell-cli: init at unstable-2023-05-16
Date: Wed, 05 Jun 2024 23:24:13 +0000
Message-ID: <262916.rc1628555330@nixpkgs.nixlore.dev>
In-Reply-To: <262916.patch.93fdac5bd41b@nixpkgs.nixlore.dev>
References: <262916@nixpkgs.nixlore.dev> <262916.patch.93fdac5bd41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262916#discussion_r1628555330
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt-shell-cli/package.nix b/pkgs/by-name/ch/chatgpt-shell-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      install -D chatgpt.sh -t $out/bin
> +
> +      runHook postInstall
> +    '';
> +
> +    postInstall = ''
> +      wrapProgram $out/bin/chatgpt.sh \
> +        --prefix PATH : ${lib.makeBinPath [ jq curl ]}

```suggestion
        --prefix PATH : ${lib.makeBinPath [ jq curl glow ]}
```
