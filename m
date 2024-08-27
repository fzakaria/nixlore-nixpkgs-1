From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gitwatch module
Date: Tue, 27 Aug 2024 05:19:32 +0000
Message-ID: <337273.rc1732140929@nixpkgs.nixlore.dev>
In-Reply-To: <337273.patch.de92f7dc040c@nixpkgs.nixlore.dev>
References: <337273@nixpkgs.nixlore.dev> <337273.patch.de92f7dc040c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337273#discussion_r1732140929
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitwatch/package.nix b/pkgs/by-name/gi/gitwatch/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    dest="$out/bin/gitwatch"
> +    cp "$src/gitwatch.sh" $dest
> +    chmod +x $dest
> +    patchShebangs $dest
> +
> +    wrapProgram $dest \
> +      --prefix PATH ';' ${
> +        lib.makeBinPath [

This is a minor nitpick, can the PATH be injected directly into the script rather than wrapping in an outer script?
