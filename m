From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 24 Sep 2024 11:03:28 +0000
Message-ID: <335751.rc1773123679@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742366188@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742366188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1773123679
X-GitHub-Login: eveeifyeve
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

> I don't think there should be any cases where this can happen, but yeah I agree this is a big footgun. As the single directory (currently) matched by this glob is named after the application though (which may be different from our package's `pname`, etc), I'm not sure how else to go about this
> 
> Maybe we could try to figure out the name from the Tauri configuration?

I Could have a look at this as it will probably require catting the file and a regex to filter out the name properly.
