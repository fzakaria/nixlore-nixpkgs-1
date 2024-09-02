From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkosi: 22 -> 24.3-unstable-2024-08-28
Date: Mon, 02 Sep 2024 15:12:08 +0000
Message-ID: <338962.rc1741053539@nixpkgs.nixlore.dev>
In-Reply-To: <338962.rc1741050621@nixpkgs.nixlore.dev>
References: <338962@nixpkgs.nixlore.dev> <338962.rc1741050621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338962#discussion_r1741053539
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -38,35 +39,52 @@ let
> [...]
> +
> +      # Rather than calling mkosi from mkosi with sys.executable, which doesn't use the Python wrappers for PATH
> +      # and PYTHONPATH, we call the wrapped binary as an entrypoint.
> +      substituteInPlace mkosi/run.py \
> +        --replace-fail 'sys.executable, "-SI", mkosi.sandbox.__file__' "\"$out/bin/mkosi-sandbox\"" \
> +        --replace-fail '"python3" if tools or not exe.is_relative_to("/usr") else exe, "-SI", "/sandbox.py"' "\"$out/bin/mkosi-sandbox\""
> +      substituteInPlace mkosi/__init__.py \
> +        --replace-fail '"python3" if (tools and config.tools_tree) or not exe.is_relative_to("/usr") else exe' "\"${python3pefile}/bin/python3.12\""

If a patch - we'd have to pre-process it with a substituting a placeholder with the actual dependency nix store path. Or is there another way? I'm actually all on your side here, but didn't have an apparent solution to this in mind
