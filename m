From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos-rebuild-ng:_improve_readability_of_error_?= =?utf-8?q?messages_containing_Pa=E2=80=A6?=
Date: Wed, 30 Apr 2025 10:45:37 +0000
Message-ID: <402997.rc2068416774@nixpkgs.nixlore.dev>
In-Reply-To: <402997.rc2068205910@nixpkgs.nixlore.dev>
References: <402997@nixpkgs.nixlore.dev> <402997.rc2068205910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402997#discussion_r2068416774
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
> @@ -127,10 +128,12 @@ def run_wrapper(
>          kwargs,
>          extra_env,
>      )
> +    # This makes error messages more readable by not having Path objects in the error message.
> +    stringified_args = [str(arg) if isinstance(arg, Path) else arg for arg in args]

I think something like this should work:

```python
    try:
        execute(sys.argv)
    except CalledProcessError as ex:
        if logger.level == logging.DEBUG:
            import traceback

            traceback.print_exc()
        else:
            # stringfy paths and join cmd so we can have improved readability of error messages
            ex = subprocess.CalledProcessError(
               ex.returncode,
               " ".join([str(cmd) if isinstance(cmd, Path) else cmd for cmd in ex.cmd]),
               ex.output,
               ex.stderr
            )
            print(str(ex), file=sys.stderr)
        # Exit with the error code of the process that failed
        sys.exit(ex.returncode)
```

Another option would just for us to have a custom error message, e.g.:

```python
print("Command '%s' returned non-zero exit status %d." % (" ".join([str(cmd) if isinstance(cmd, Path) else cmd for cmd in ex.cmd]), ex.returncode))
```

The only issue with that approach is that `CalledProcessError` has a special handling for negative exit codes (that it assumes it is a signal), but we can re-implement that if we want and it is not like we are losing too much even if we don't.
