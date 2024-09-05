From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Thu, 05 Sep 2024 17:48:43 +0000
Message-ID: <335751.rc1745943238@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742366188@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742366188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1745943238
X-GitHub-Login: getchoo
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

I don't think there should be any cases where this can happen, but yeah I agree this is a big footgun. As the single directory (currently) matched by this glob is named after the application though (which may be different from our package's `pname`, etc), I'm not sure how else to go about this

Maybe we could try to figure out the name from the Tauri configuration?
