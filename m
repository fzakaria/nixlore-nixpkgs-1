From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeDesktopItem: allow configuring output directory
Date: Mon, 06 Jan 2025 05:37:50 +0000
Message-ID: <368983.rc1903674455@nixpkgs.nixlore.dev>
In-Reply-To: <368983.patch.a93fdbaa7746@nixpkgs.nixlore.dev>
References: <368983@nixpkgs.nixlore.dev> <368983.patch.a93fdbaa7746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368983#discussion_r1903674455
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
> @@ -1,119 +1,207 @@
> [...]
> +    actionsRendered = lib.mapAttrsToList renderAction actions;
> +
> +    extension = if type == "Directory" then "directory" else "desktop";
> +    content = [ mainSectionRendered ] ++ actionsRendered;
> +  in
> +  writeTextFile {
> +    name = "${name}.${extension}";
> +    destination = if lib.hasSuffix "/" destination then "${destination}${name}.${extension}" else "${destination}/${name}.${extension}";

Would it be a better idea to throw instead if it has the suffix ? In that case, an assert statement can be added at the start of the function and this condition can be simplified.
