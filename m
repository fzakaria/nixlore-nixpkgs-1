From: "noamsto" <noamsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Mon, 21 Oct 2024 06:47:06 +0000
Message-ID: <329349.rc1808191297@nixpkgs.nixlore.dev>
In-Reply-To: <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1808191297
X-GitHub-Login: noamsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    patchShebangs $out/lib/aicommit2/dist/cli.mjs
> +    ln -s $out/lib/aicommit2/dist/cli.mjs $out/bin/aicommit2
> +    ln -s $out/lib/aicommit2/dist/cli.mjs $out/bin/aic2
> +  '';

patchShebangs automatically happen and works well.
If you want you can remove the patchShebangs line and move the symlinks to InstallPhase,
and then remove the preFixup phase....
