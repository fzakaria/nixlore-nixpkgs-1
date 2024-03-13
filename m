From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 15:48:00 +0000
Message-ID: <294532.rc1523516882@nixpkgs.nixlore.dev>
In-Reply-To: <294532.rc1523102032@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.rc1523102032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523516882
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    tar -C $out/opt --strip=1 -x -f $src
> +    ln -s $out/opt/toolmanifest.vdf $out/bin/toolmanifest.vdf
> +    install -Dm644 $out/opt/compatibilitytool.vdf $out/bin/compatibilitytool.vdf
> +    sed -i "s#\"install_path\" \".\"#\"install_path\" \"$out\/opt\/\"#g"  $out/bin/compatibilitytool.vdf
> +    runHook postBuild
> +  '';
> +
> +  passthru.updateScript = writeScript "update-proton-ge" ''

In that case it'd be great to have that as an explanation as a comment.
