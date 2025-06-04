From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Wed, 04 Jun 2025 20:11:16 +0000
Message-ID: <412863.rc2127360910@nixpkgs.nixlore.dev>
In-Reply-To: <412863.rc2119658029@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev> <412863.rc2119658029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#discussion_r2127360910
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchPypi,
> +  rustPlatform,
> +  maturin,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "pyrefly";
> +  version = "0.17.1";
> +  format = "pyproject";

I think `pyproject = true;` an indirect default nowadays. You can safely remove it. It causes a rebuild, and it has a different output. But with `--check` I found out that the build isn't reproducible anyways:

```
error: derivation '/nix/store/pcinwg72q15sykpq7jc6pi8psh3sck2a-pyrefly-0.17.1.drv' may not be deterministic: output '/nix/store/a8w3n650dwvv0qiwly397wf7fq9m49dd-pyrefly-0.17.1-dist' differs
```

But `diffoscope with-pyproject-true without-pyproject-true` only reports differences in the python bytecode, the `pyrefly` binary, and `lib/python3.12/site-packages/pyrefly-0.17.1.dist-info/RECORD`, where the latter contains a sha256sum of the `pyrefly` binary so that doesn't really count. The new output still works though.

Diffoscope (`pyproject` set/unset): [diff.html.gz](https://github.com/user-attachments/files/20598248/diff.html.gz)
Diffoscope (`pyproject` unset, two builds): [diff.html.gz](https://github.com/user-attachments/files/20598431/diff.html.gz)
