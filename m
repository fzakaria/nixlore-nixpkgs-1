From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Thu, 18 Jul 2024 11:13:44 +0000
Message-ID: <326272.rc1682661997@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1677166082@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1677166082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1682661997
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    install -D -m 644 -v LICENCE.broadcom "$out/share/licenses/$pname/LICENSE"
> +    install -D -t "$out/lib/libfprint-2/tod-1/" -m 644 -v usr/lib/x86_64-linux-gnu/libfprint-2/tod-1/libfprint-2-tod-1-broadcom.so
> +    install -D -t "$out/lib/udev/rules.d/"      -m 644 -v lib/udev/rules.d/60-libfprint-2-device-broadcom.rules
> +  '';
> +
> +  postFixup = ''
> +    echo fopen64 fopen_wrapper > fopen_name_map
> +    ${patchelfUnstable}/bin/patchelf \

Good point. I copy-pasted the patchelfUnstable usage from another nixpkgs package and didn't think too much about this, but you're right. I will update it accordingly.
