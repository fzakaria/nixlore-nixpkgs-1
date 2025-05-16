From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.dulwich: 0.22.7 -> 0.22.8
Date: Fri, 16 May 2025 15:47:12 +0000
Message-ID: <387263.rc2093294185@nixpkgs.nixlore.dev>
In-Reply-To: <387263.patch.303cfeaae11e@nixpkgs.nixlore.dev>
References: <387263@nixpkgs.nixlore.dev> <387263.patch.303cfeaae11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387263#discussion_r2093294185
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -55,18 +58,18 @@ buildPythonApplication rec {
> [...]
>      babel
> -    jedi
>      better-exceptions
> -    pydot
> -    pillow
>      defusedxml
>      dulwich
> +    gaphas

I get a `ModuleNotFoundError` when running gaphor 3.0.0 right on the welcome screen, because [Gaphor expects gaphas<5](https://github.com/gaphor/gaphor/blob/3.0.0/pyproject.toml#L38), but gaphas 5.0.x is installed.
```python
...
  File "/nix/store/j4nrskrh72s9g2yfw0gshf25mwzqb54b-gaphor-3.0.0/lib/python3.12/site-packages/gaphor/ui/elementeditor.py", line 33, in <module>
    from gaphor.ui.modelmerge import ModelMerge
  File "/nix/store/j4nrskrh72s9g2yfw0gshf25mwzqb54b-gaphor-3.0.0/lib/python3.12/site-packages/gaphor/ui/modelmerge/__init__.py", line 3, in <module>
    from gaphor.ui.modelmerge.editor import ModelMerge
  File "/nix/store/j4nrskrh72s9g2yfw0gshf25mwzqb54b-gaphor-3.0.0/lib/python3.12/site-packages/gaphor/ui/modelmerge/editor.py", line 3, in <module>
    from gaphas.decorators import nonrecursive
ModuleNotFoundError: No module named 'gaphas.decorators'
```
```console
$ ls -1d /nix/store/*gaphas*/
/nix/store/665nh4r33gbwjqdcl390n47isczwc0ds-python3.12-gaphas-5.0.0/
/nix/store/6vyivz2bls8vm3ljyv0xrq8267yfizki-python3.12-gaphas-5.0.3/
/nix/store/b3hpbhw617207kq3nmb2swp5di0gvwdr-python3.12-gaphas-5.0.0/
/nix/store/kd0rf9ra4f6myxb4094h5vwl3bqik3nv-python3.12-gaphas-5.0.3/
```
Cc @getchoo (as of #378026)
