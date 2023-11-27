From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: jupyter doc & API discussion
Date: Mon, 27 Nov 2023 22:34:26 +0000
Message-ID: <269331.c1828738406@nixpkgs.nixlore.dev>
In-Reply-To: <269331@nixpkgs.nixlore.dev>
References: <269331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269331#issuecomment-1828738406
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to create a multikernel jupyter experience and this was a bit maddening. Here was my experience writing the following shell
```
let
	python3PkgsFn = ps: [
	ps.numpy
	ps.scipy
	ps.matplotlib
	ps.graphviz
	ps.tensorflow
	ps.scikit-learn
	ps.numpy
	ps.keras
	];
	pyEnv = pkgs.python3.withPackages(python3PkgsFn);

	kernel-definitions = {
		python3 = mkPythonKernelDef pyEnv;
		haskell = mkHaskellKernel ghcEnv;
	};

	# creates a folder with kernels/ subpath
	allKernels = pkgs.jupyter-kernel.create {
	definitions = kernel-definitions;

	};

	/* for now must contain ihaskell */
	ghcEnv = pkgs.haskellPackages.ghcWithPackages (p: with p; [
	aeson
	ihaskell
	ihaskell-blaze
	]);


	/* jupyter console is an attrset of 2 functions 
	*/
	jup-console = pkgs.jupyter-console.mkConsole {

	definitions = kernel-definitions;
	# why ?
	kernel = null; 
	};

in
pkgs.mkShell {
	buildInputs = [
	allKernels
	# -notebook
	pkgs.jupyter

	jup-console

	];

					

	shellHook = ''
	echo "ohayo "
	echo "${allKernels} "
	export JUPYTER_PATH=${allKernels}
	export IPYTHONDIR=_ipythondir
	export JUPYTER_CONFIG_DIR=_jupyter_cfg
	'';
	};
```
1/ When I enter the shell without setting the value of IPYTHONDIR, it gets set to /ipython, which triggers:
```
  jupyter-console 
/nix/store/5s5djlfcb1l655fwkydm8hrsksckqrh3-python3-3.11.6-env/lib/python3.11/site-packages/IPython/paths.py:69: UserWarning: IPython parent '/' is not a writable location, using a temp directory.
  warn("IPython parent '{0}' is not a writable location,"
/nix/store/r4rwxai2g45i3ax51ic7k6flsvhg3yz3-python3-3.11.6-env/bin/python3.11: No module named ipykernel_launcher
^CTraceback (most recent call last):
  File "/nix/store/1rh6y3hlhwj3idgg16149wg0nf5sw8vy-python3.11-jupyter-console-6.6.3/bin/.jupyter-console-wrapped", line 9, in <module>
  sys.exit(main())
  echo $IPYTHONDIR
  /ipython

```
2/ similarly, if I dont set JUPYTER_CONFIG_DIR I get:
```
jupyter-console

.py", line 26, in ensure_dir_exists
    os.makedirs(path, mode=mode)
  File "<frozen os>", line 225, in makedirs
PermissionError: [Errno 13] Permission denied: '/jupyter'
$ echo $JUPYTER_CONFIG_DIR 
/jupyter
```
3/ the all-packages.nix ihaskell derivation is backwards: instead of being haskellPackages.ihaskell,
it's a python environment with a ihaskell kernel

4/ similarly, when I entered my shell and ran `jupyter kernelspec list --debug`
it was only listing a python kernel even though my JUPYTER_PATH contained haskell and python.
Turns out  that the jupyter wrapper sets (no prefix, no suffix) the path to:
	"--set JUPYTER_PATH ${jupyter-kernel.create { inherit definitions; }}"
While discarding the environment JUPYTER_PATH could be defensible from a purity point of view, I found that surprising too. It should have no kernel by default. The API should make it clearer that it embeds kernels.
Like jupyter.withKernels() or wrapJupyter jupyter kernels; the `jupyter.override { definitions ? defaultDef }` is treacherous.

5/ I've got the same feeling about pkgs/applications/editors/jupyter/console.nix, looks it doesn't know what it wants to be.
It would be cleaner to have `wrapJupyter jupyter-console kernels` or `jupyter-console.withKernels(kernels)`

What I would like to do:

1. add jupyter/lib.nix with some common functions
2. add a jupyter/README.md on how to use the API (which we can migrate to the official doc later on)
3. maybe standardize interpreter wrappers to have a `.jupyterKernel` attribute ?
4. I quite like the jupyter.withPackages(...) but to generalize this, I wonder if `wrapJupyter jupyter kernels` is not more easier. Opinions ?
5. remove pkgs/applications/editors/jupyter/console.nix ?

As for backwards compability we would throw exceptions with the new way to define the equivalent ?

I am willing to prepare an MR if there is interest/agreement.
