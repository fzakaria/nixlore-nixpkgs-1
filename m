From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonRelaxDepsHook not being strict enough with package names including `-`
Date: Wed, 12 Jun 2024 05:12:52 +0000
Message-ID: <319223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319223
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I recently encountered an issue with pythonRelaxDepsHook and package names with dashes in them.

The python package I was building a derivation for had two dependencies:
```
    "python-dotenv~=1.0.0",
    "python-dateutil~=2.8.2",
```
When trying to build the derivation, the pythonRuntimeDepsCheckHook started to say:
```
       > Checking runtime dependencies for mypackage-1.0.0-py3-none-any.whl
       >   - python not installed
       >   - python not installed
```
Which was really confusing. I found few hours later that it happened because I incorrectly had "python" listed in the `pythonRelaxDepsHook`.
Because of that, both `python-dotenv` and `python-dateutils`, became `python` in the METADATA file.

I wonder if we can maybe make pythonRelaxDepsHook more strict on the package name.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Call this script:
```bash
cat <<EOF > METADATA
Metadata-Version: 2.1
Name: my-package
Version: 1.0.0
Summary: MyPackage
Requires-Dist: python-dateutil ~=2.8.2
EOF

pythonRelaxDeps=("python")

_pythonRelaxDeps() {
    local -r metadata_file="$1"

    if [[ -z "${pythonRelaxDeps:-}" ]] || [[ "$pythonRelaxDeps" == 0 ]]; then
        return
    elif [[ "$pythonRelaxDeps" == 1 ]]; then
        sed -i "$metadata_file" -r \
            -e 's/(Requires-Dist: [a-zA-Z0-9_.-]+\s*(\[[^]]+\])?)[^;]*(;.*)?/\1\3/'
    else
        for dep in $pythonRelaxDeps; do
            sed -i "$metadata_file" -r \
                -e "s/(Requires-Dist: $dep\s*(\[[^]]+\])?)[^;]*(;.*)?/\1\3/i"
        done
    fi
}
_pythonRelaxDeps METADATA
```
As you can see, the resulting METADATA file now contains:
```
Metadata-Version: 2.1
Name: my-package
Version: 1.0.0
Summary: MyPackage
Requires-Dist: python
```
### Expected behavior

We should be more strict so here, because I only specified "python" in the pythonRelaxDeps the resulting `Requires-Dist` should have been kept to `Requires-Dist: python-dateutil ~=2.8.2`

### Notify maintainers

@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2-zen1, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/home/pcboy/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319223
