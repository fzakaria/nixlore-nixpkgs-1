From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 21:31:16 +0000
Message-ID: <381233.rc1951636614@nixpkgs.nixlore.dev>
In-Reply-To: <381233.rc1951541181@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.rc1951541181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951636614
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-parts/bash-path.patch b/pkgs/development/python-modules/craft-parts/bash-path.patch
> @@ -39,3 +28,56 @@ index b8d8f11..fce0e72 100644
> [...]
> + 
> +         assert get_mode(build_script_path) == 0o755
> +         with open(build_script_path) as file:
> ++            import shutil
> +             assert file.read() == dedent(
> +                 f"""\
> +-                #!/bin/bash
> ++                #!{shutil.which('bash')}

Oh I see your point -- yes, that's true, but I'd still need to patch either way to remove the explicit references to `/bin/bash` and `/usr/bin/sh` and the path lookup for java :(
