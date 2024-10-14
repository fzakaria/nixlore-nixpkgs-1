From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixedit: init at 1.0.0
Date: Mon, 14 Oct 2024 09:06:29 +0000
Message-ID: <348231.rc1799037451@nixpkgs.nixlore.dev>
In-Reply-To: <348231.patch.bb9cf5f8379e@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev> <348231.patch.bb9cf5f8379e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231#discussion_r1799037451
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    # Ensure they are executable
> +    chmod +x $out/bin/nixedit
> +
> +    # Wrap nixedit to include the necessary dependencies in PATH
> +    wrapProgram $out/bin/nixedit --prefix PATH : \
> +      "${
> +        lib.makeBinPath [

If you use the `finalAttrs` pattern, you could simply reuse the list defined in `buildInputs` and avoid duplicates.
