From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Mon, 02 Dec 2024 01:20:12 +0000
Message-ID: <356622.rc1865096795@nixpkgs.nixlore.dev>
In-Reply-To: <356622.rc1864920234@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.rc1864920234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1865096795
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,31 +1,124 @@
> [...]
> +  # upstream does not include setup.py
> +  #
> +  patchPhase = ''
> +    cat > setup.py <<EOF
> +      from setuptools import setup
> +      setup(
> +        name = "${pname}",
> +        version = "${version}",

https://matt-rickard.com/avoiding-footguns

If you want a silly example:

> [!CAUTION]
> DO NOT RUN THIS
```shell
cat <<EOF >foobar.py
# prevent use of `sudo rm -rf / --no-preserve-root`
with open(file, "r") as f:
    data = f.read()
data = data.replace(
    "sudo rm -rf / --no-preserve-root",
    "echo sudo rm -rf / --no-preserve-root",
)
with open(file, "w") as f:
    f.write(data)
EOF
```
Avoiding footguns by default should never be considered bad practice. The code might be fine now, but a later contributor may trigger an unwanted case

> searching nixos/nixpkgs for $pname declaration without braces, I don't see any adoption of this practice

true, we actively try and avoid using `pname`.
```suggestion
        name = "pyfa",
        version = "$version",
```
but personally I still prefer using `'EOF'`

> Try if it works first

`buildPythonApplication` does not yet support the `finalAttrs` pattern AFAIK.
