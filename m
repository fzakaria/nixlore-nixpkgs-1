From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 20:21:57 +0000
Message-ID: <381233.rc1951541181@nixpkgs.nixlore.dev>
In-Reply-To: <381233.patch.54c767c8896b@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.patch.54c767c8896b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951541181
X-GitHub-Login: drupol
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

Why not simply `"bash"`, so you would not need a patch.
