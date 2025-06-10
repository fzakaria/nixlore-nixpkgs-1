From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Tue, 10 Jun 2025 18:01:04 +0000
Message-ID: <413785.rc2138493192@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2132504132@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2132504132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2138493192
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -73,115 +32,41 @@ let
> [...]
> -      cp -r bin $out/bin
> -      # mkdir -p $out/share/cursor
> -      # cp -ar ${appimageContents}/usr/share $out/
> +  src =
> +    if hostPlatform.isLinux then
> +      appimageTools.extract {
> +        inherit pname version;
> +        src = source;

> How do I test it on Darwin easily? I only have a Linux machine

GitHub runners can provide a build environment but you can't run cursor there obviously. Nix Community provides a darwin builder too, but no GUI access, sadly.

My suggestion would be to wait until you finish your work for the Linux package. Then someone with access to a darwin machine (@sarahec) can clone your branch, make and test the changes needed, then send a PR to your branch or send you their patch file, which you can then apply to your branch.

Once it all works, we can merge.
