From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomboy-ng: init at 0.40
Date: Sun, 09 Jun 2024 08:49:59 +0000
Message-ID: <318263.rc1632212549@nixpkgs.nixlore.dev>
In-Reply-To: <318263.rc1632120624@nixpkgs.nixlore.dev>
References: <318263@nixpkgs.nixlore.dev> <318263.rc1632120624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318263#discussion_r1632212549
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    patches = [ ./simplify-build-script.patch ];
> +
> +    preBuild = "ln -s ../kcontrols kcontrols";
> +
> +    makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +    passthru.updateScript = nix-update-script { };

There is no reason to include `kcontrols` in `passthru`, as it is directly used by the derivation. I think it should just be a regular attribute of the derivation.
