From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Mon, 14 Jul 2025 10:34:46 +0000
Message-ID: <423177.rc2204519345@nixpkgs.nixlore.dev>
In-Reply-To: <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2204519345
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir --parents $out/bin/
> +      cp gogh.sh $out/bin/${finalAttrs.meta.mainProgram}
> +      cp *.py $out/bin/
> +      cp apply-colors.sh $out/bin/
> +      cp -r installs themes $out/bin/

Thanks for the comment.  What's your suggestion here?  How can I make the main script be able to call the python scripts at runtime without copying them to `$out/bin/`?
