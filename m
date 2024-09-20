From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 12:43:49 +0000
Message-ID: <343252.rc1768558080@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1768550236@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1768550236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768558080
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -0,0 +1,198 @@
> [...]
> +                # check that we build the final image with the same intermediate image for
> +                # which the injected UKI was built by comparing the UKI cmdline with the repart output
> +                # of the intermediate image
> +                ukify --json=short inspect ${config.system.build.uki}/${config.system.boot.loader.ukiFile} \
> +                  | assert_uki_repart_match.py "${config.system.build.intermediateImage}/repart-output.json"
> +
> +                # copy the uncompressed intermediate image, so that systemd-repart picks it up
> +                cp -v ${config.system.build.intermediateImage}/${config.image.repart.imageFileBasename}.raw .

What do you mean with timestamps?
This copies the intermediate image from the read-only store to the build directory of the final image. The next command makes the copy writable
