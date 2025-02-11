From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 20:46:20 +0000
Message-ID: <381233.rc1951578371@nixpkgs.nixlore.dev>
In-Reply-To: <381233.rc1951541181@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.rc1951541181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951578371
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

Because it still wouldn't be available at `/bin/bash`, right? And `/usr/bin/env` doesn't seem to be available in the build env, either.
