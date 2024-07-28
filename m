From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vscode-runner: init at 1.6.1
Date: Sun, 28 Jul 2024 20:38:46 +0000
Message-ID: <330659.rc1694320474@nixpkgs.nixlore.dev>
In-Reply-To: <330659.patch.ca51eec93ec9@nixpkgs.nixlore.dev>
References: <330659@nixpkgs.nixlore.dev> <330659.patch.ca51eec93ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330659#discussion_r1694320474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  preFixup = ''
> +    wrapProgram $out/bin/vscode_runner \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ sqlite ]}
> +  '';
> +
> +  postInstall = ''
> +    substituteInPlace ./package/codes.merritt.vscode_runner.service \
> +      --replace "Exec=" "Exec=$out/bin/vscode_runner"

```suggestion
      --replace-fail "Exec=" "Exec=$out/bin/vscode_runner"
```
