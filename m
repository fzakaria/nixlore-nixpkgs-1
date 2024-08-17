From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 01:20:11 +0000
Message-ID: <335277.rc1720508946@nixpkgs.nixlore.dev>
In-Reply-To: <335277.patch.9994e4df96fd@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.patch.9994e4df96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1720508946
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $xxd/bin
> +    ln -s $out/bin/tinyxxd $xxd/bin/xxd
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/xyproto/tinyxxd";
> +    description = "Drop-in replacement and standalone version of the hex dump utility that comes with ViM";
> +    license = lib.licenses.gpl2;

This needs to be `lib.licenses.gpl2Only` or `lib.licenses.gpl2Plus`. The Arch package implies the latter, but the repository seems to mostly imply the former. It’s also lacking a credit for the original author Juergen Weigert. I will raise these concerns upstream and we should resolve them before merging this.
