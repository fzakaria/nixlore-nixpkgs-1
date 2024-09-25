From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 4.0.2
Date: Wed, 25 Sep 2024 12:36:57 +0000
Message-ID: <339059.rc1775149172@nixpkgs.nixlore.dev>
In-Reply-To: <339059.rc1775091854@nixpkgs.nixlore.dev>
References: <339059@nixpkgs.nixlore.dev> <339059.rc1775091854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339059#discussion_r1775149172
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "auth-v(.*)"
> +    ];
> +  };

One can use `_experimental-update-script-combinators` for it. I have it working locally and wanted to add it with an PR later :)

Long term it could be added to https://github.com/Mic92/nix-update like with `Cargo.lock`.

That still leaves `gitHashes` and `simple-icons` but maybe a custom script could update them too.
