From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags-lsp: init at 0.6.1
Date: Thu, 30 Jan 2025 06:00:01 +0000
Message-ID: <377695.rc1935046877@nixpkgs.nixlore.dev>
In-Reply-To: <377695.rc1934212213@nixpkgs.nixlore.dev>
References: <377695@nixpkgs.nixlore.dev> <377695.rc1934212213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377695#discussion_r1935046877
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctags-lsp/package.nix b/pkgs/by-name/ct/ctags-lsp/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    wrapProgram $out/bin/ctags-lsp \
> +      --prefix PATH : ${lib.makeBinPath [ universal-ctags ]}
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +  passthru.updateScript = nix-update-script { };

Done, thanks!
