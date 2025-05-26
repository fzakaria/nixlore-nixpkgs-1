From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Mon, 26 May 2025 05:11:05 +0000
Message-ID: <406611.rc2106522142@nixpkgs.nixlore.dev>
In-Reply-To: <406611.patch.0b9728c853a3@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev> <406611.patch.0b9728c853a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#discussion_r2106522142
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    install -m644 -t $udev/lib/udev/rules.d $src/heimdall/60-heimdall.rules
> +  '';
> +
> +  postFixup = lib.optional enableGUI ''
> +    # heimdall cli looked up from PATH by gui
> +    wrapProgram $out/bin/heimdall-frontend \
> +      --prefix PATH : $out/bin
> +  '';

```suggestion
  # heimdall cli looked up from PATH by gui
  preFixup = lib.optional enableGUI ''
    qtWrapperArgs+=(--prefix PATH : "$out/bin")
  '';
```
