From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlogoffline: 1.1.4 -> 1.1.5
Date: Tue, 27 Feb 2024 13:15:11 +0000
Message-ID: <291793.rc1504212911@nixpkgs.nixlore.dev>
In-Reply-To: <291793.patch.40095d718424@nixpkgs.nixlore.dev>
References: <291793@nixpkgs.nixlore.dev> <291793.patch.40095d718424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291793#discussion_r1504212911
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudlogoffline/package.nix b/pkgs/by-name/cl/cloudlogoffline/package.nix
> @@ -44,6 +42,15 @@ stdenv.mkDerivation (self: {
> [...]
> +    # FIXME: For some reason, the Info.plist isn't copied correctly to
> +    # the application bundle when building normally, instead creating an
> +    # empty file. This doesn't happen when building in a dev shell with
> +    # genericBuild.
> +    # So, just copy the file manually.
> +    plistPath="$out/Applications/CloudLogOffline.app/Contents/Info.plist"
> +    [[ -s "$plistPath" ]] && { echo "expected Info.plist to be empty; workaround no longer needed?"; exit 1; }
> +    install -m644 macos/Info.plist $out/Applications/CloudLogOffline.app/Contents/Info.plist

If someone knows what is going on here, please advise. qmake just seems to silently fail to copy the plist, only when running nix build.
