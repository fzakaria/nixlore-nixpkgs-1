From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trash-d: init at 20
Date: Sat, 26 Apr 2025 19:28:03 +0000
Message-ID: <402078.rc2061557225@nixpkgs.nixlore.dev>
In-Reply-To: <402078.patch.e21bfdc66f1e@nixpkgs.nixlore.dev>
References: <402078@nixpkgs.nixlore.dev> <402078.patch.e21bfdc66f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402078#discussion_r2061557225
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trash-d/package.nix b/pkgs/by-name/tr/trash-d/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +    # don't compile as static binary
> +    substituteInPlace dub.json \
> +      --replace-fail '["-static"]' '[]'
> +
> +    # configure the default task for `just`
> +    substituteInPlace Justfile \
> +      --replace-fail '@just --list' '@just all'

Wouldn't a patch be more suitable for this...?
