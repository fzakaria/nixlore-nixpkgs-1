From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsam-basic: fix
Date: Fri, 04 Jul 2025 06:47:58 +0000
Message-ID: <422289.rc2184551654@nixpkgs.nixlore.dev>
In-Reply-To: <422289.patch.9b1bb7c00a5f@nixpkgs.nixlore.dev>
References: <422289@nixpkgs.nixlore.dev> <422289.patch.9b1bb7c00a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422289#discussion_r2184551654
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfsam-basic/default.nix b/pkgs/applications/misc/pdfsam-basic/default.nix
> @@ -1,65 +1,96 @@
> [...]
>  
> -  preFixup = ''
> -    gappsWrapperArgs+=(--set JAVA_HOME "${jdk21}" --set PDFSAM_JAVA_PATH "${jdk21}")
> -  '';
> +    substituteInPlace usr/share/applications/pdfsam-basic.desktop \
> +      --replace-fail "/opt/pdfsam-basic/bin/" "" \
> +      --replace-fail "Path=/opt/pdfsam-basic/" "Path=$out/share/pdfsam-basic" \
> +      --replace-fail "/opt/pdfsam-basic/icon.svg" "pdfsam-basic"

question(non-blocking): How about using `desktop-file-edit` for patching?
