From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtultra: init at 1.5.5
Date: Thu, 18 Jul 2024 15:20:53 +0000
Message-ID: <325277.rc1683043283@nixpkgs.nixlore.dev>
In-Reply-To: <325277.patch.8ed68d766082@nixpkgs.nixlore.dev>
References: <325277@nixpkgs.nixlore.dev> <325277.patch.8ed68d766082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325277#discussion_r1683043283
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtultra/package.nix b/pkgs/by-name/gt/gtultra/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +    install -Dm755 ${
> +      if stdenv.hostPlatform.isDarwin then "mac" else "linux"
> +    }/{gtultra,mod2sng2,ss2stereo} -t $out/bin
> +    convert src/goattrk2.bmp gtultra.png
> +    install -Dm644 gtultra.png $out/share/icons/hicolor/32x32/apps/gtultra.png
> +    install -Dm644 GTUltra.pdf $out/share/doc/gtultra/GTUltra.pdf
> +

I think we should also install the examples. I was abit lost on how to check functionality because inputting notes produced no audio, so having something to load is useful to check in case it's a user issue.

Our goattracker packages don't do this either, so that's something to improve there as well.

```suggestion
    mkdir -p $out/share/gtultra
    cp -r examples $out/share/gtultra/

```
