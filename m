From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 20:57:37 +0000
Message-ID: <274220.rc1427275908@nixpkgs.nixlore.dev>
In-Reply-To: <274220.rc1427167189@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev> <274220.rc1427167189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#discussion_r1427275908
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
> @@ -29,44 +22,33 @@ python39.pkgs.buildPythonPackage rec {
> [...]
> +  # The binary entrypoint and udev rules are placed to the wrong place.
> +  # Move them to their default location.
> +  preFixup = ''
> +    mv $out/${python.sitePackages}/usr/sbin $out/bin
> +    rm $out/bin/waagent2.0
> +    rmdir $out/${python.sitePackages}/usr
> +
> +    mv $out/${python.sitePackages}/etc $out/

The proposed workaround in https://github.com/NixOS/nixpkgs/blob/fd7914c96f7c006047e0154dd239aa2396478094/doc/languages-frameworks/python.section.md?plain=1#L1684-L1689 doesn't work, because there's a lot more occurences. The entire file is 372 lines. I really think having 4 lines in fixup to move things into the right location is fine.
