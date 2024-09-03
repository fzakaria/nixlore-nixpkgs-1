From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 03 Sep 2024 16:35:32 +0000
Message-ID: <335751.rc1742366188@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.b833d6a1d3ec@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.b833d6a1d3ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1742366188
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
> @@ -0,0 +1,55 @@
> [...]
> +    installScript =
> +      {
> +        darwin = ''
> +          mv "$tmpDir"/bundle/macos $out/Applications
> +        '';
> +
> +        linux = ''
> +          mv "$tmpDir"/bundle/deb/*/data/usr $out

if this `*` expands to more than one item, this mv is going off the rails.
