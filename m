From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add support for building fully dm-verity protected images with systemd-repart
Date: Fri, 20 Sep 2024 12:50:03 +0000
Message-ID: <343252.rc1768565561@nixpkgs.nixlore.dev>
In-Reply-To: <343252.rc1768550236@nixpkgs.nixlore.dev>
References: <343252@nixpkgs.nixlore.dev> <343252.rc1768550236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343252#discussion_r1768565561
X-GitHub-Login: msanft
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

Sorry, I misread what you're doing here.
