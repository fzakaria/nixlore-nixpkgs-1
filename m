From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Mon, 06 Jan 2025 12:46:56 +0000
Message-ID: <366194.rc1904110786@nixpkgs.nixlore.dev>
In-Reply-To: <366194.rc1900761576@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.rc1900761576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1904110786
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +        "${noto-fonts}/share/fonts/noto"
> +        "${hanazono}/share/fonts/truetype"
> +      ];
> +    };
> +
> +    # The original get-fonts.sh is currently broken, see https://github.com/gravitystorm/openstreetmap-carto/issues/5013
> +    # This original script also does not aim to reproducible. It does not do any commit pinning or checksumming.
> +    get_fonts = writeShellApplication {

The original `get_fonts.sh` script downloads fonts needed for properly rendering the map into a new directory in the current working directory. You can see an example of it being used (or at least prepared for use) here: https://github.com/tfc/nixos-openstreetmap/blob/0fd30b016eb838395d85948b9ecf00ff59b4581d/openstreetmap.nix#L67-L74. In that example `renderd` later makes use of these files.

I don't like the original script:
- It's currently broken, see https://github.com/gravitystorm/openstreetmap-carto/issues/5013
- It spews warnings while running
- It downloads old versions of the fonts from (among other places) a now archived repository
- It doesn't do any checksumming or signature verification
So I replaced it with my own version which just reuses fonts already packaged in Nixpkgs. I'm not using it in the NixOS test because I can pass the fonts directly to Nik4, which is more declarative than running an imperative step first.
The reason why I chose to use the Nix CLI instead of copying the files was that I disliked the files being duplicated on disk. Nix just creates a symlink. But since you seem to really dislike using the Nix CLI, I replaced the call to `nix` with `cp`. I had to use `--dereference` since otherwise `cp` just copies the symlinks to the files in the Nix store themselves, which are not known to the garbage collector and will thus be deleted eventually.
