From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Fri, 12 Jul 2024 10:58:18 +0000
Message-ID: <326094.rc1675683789@nixpkgs.nixlore.dev>
In-Reply-To: <326094.rc1675587785@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev> <326094.rc1675587785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1675683789
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -35,14 +35,22 @@ let
> [...]
>            for prg in *; do
>              if [ -f "$prg" ]; then
>                rm -f "$out/bin/$prg"
>                if [ -x "$prg" ]; then
> -                makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set NIX_PYTHONPREFIX "$out" --set NIX_PYTHONEXECUTABLE ${pythonExecutable} --set NIX_PYTHONPATH ${pythonPath} ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}
> +                if [ -f ".$prg-wrapped" ]; then
> +                  echo "#!${pythonExecutable}" > "$out/bin/$prg"
> +                  sed -e '1d' -e '3d' ".$prg-wrapped" >> "$out/bin/$prg"

And it still deletes part of `pretalx-manage`:

```
#!/nix/store/pc8n829fmq2494s5vadw7cppiwfn68a7-python3-3.12.4-env/bin/python3.12
import sys;import site;import functools;sys.argv[0] = '/nix/store/07rcj9vcgvmsq7aqgi39csw7ypsyv990-pretalx-2024.1.0/bin/pretalx-manage';functools.reduce(lambda k, p: site.addsitedir(p, k), [';
import sys

if __name__ == "__main__":
    os.environ.setdefault("DJANGO_SETTINGS_MODULE", "pretalx.settings")

    from django.core.management import execute_from_command_line

    execute_from_command_line(sys.argv)
```

vs https://github.com/pretalx/pretalx/blob/v2024.1.0/src/manage.py

missing the os import.
