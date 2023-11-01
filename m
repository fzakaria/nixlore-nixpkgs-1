From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix run .#jupyter-all` generates errors that make it unusable
Date: Wed, 01 Nov 2023 16:38:48 +0000
Message-ID: <264840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264840
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've had issues with jupyenv ([infinite recursion](https://github.com/tweag/jupyenv/issues/525), solved by https://github.com/tweag/jupyenv/pull/524) and while trying to solve it thought I would use the nixpkgs infra added in https://github.com/NixOS/nixpkgs/pull/247428
```
[I 2023-11-01 17:28:35.789 ServerApp] Package notebook took 0.0000s to import
[I 2023-11-01 17:28:35.793 ServerApp] notebook | extension was successfully linked.
[I 2023-11-01 17:28:35.809 ServerApp] notebook | extension was successfully loaded.
[I 2023-11-01 17:28:35.810 ServerApp] The port 8888 is already in use, trying another port.
[I 2023-11-01 17:28:35.810 ServerApp] Serving notebooks from local directory: /home/teto/nixpkgs
[I 2023-11-01 17:28:35.810 ServerApp] Jupyter Server 2.7.3 is running at:
[I 2023-11-01 17:28:35.810 ServerApp] http://localhost:8889/tree?token=0fe1db1eb32be23ee18bf23e00e25e80d3116098fc8447ae
[I 2023-11-01 17:28:35.810 ServerApp]     http://127.0.0.1:8889/tree?token=0fe1db1eb32be23ee18bf23e00e25e80d3116098fc8447ae
[I 2023-11-01 17:28:35.811 ServerApp] Use Control-C to stop this server and shut down all kernels (twice to skip confirmation).
[C 2023-11-01 17:28:35.863 ServerApp] 
    
    To access the server, open this file in a browser:
        file:///home/teto/.local/share/jupyter/runtime/jpserver-296526-open.html
    Or copy and paste one of these URLs:
        http://localhost:8889/tree?token=0fe1db1eb32be23ee18bf23e00e25e80d3116098fc8447ae
        http://127.0.0.1:8889/tree?token=0fe1db1eb32be23ee18bf23e00e25e80d3116098fc8447ae
/nix/store/18636203zf1d2s147gfwc4pxcqxmw3v7-python3.11-ipython-8.15.0/lib/python3.11/site-packages/IPython/paths.py:69: UserWarning: IPython parent '/' is not a writable location, using a temp directory.
  warn("IPython parent '{0}' is not a writable location,"
[W 2023-11-01 17:28:38.294 JupyterNotebookApp] Missing or misshapen translation settings schema:
    HTTP 404: Not Found (Schema not found: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/share/jupyter/lab/schemas/@jupyterlab/translation-extension/plugin.json)
[W 2023-11-01 17:28:38.294 JupyterNotebookApp] Settings directory does not exist at /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/share/jupyter/lab/schemas
[W 2023-11-01 17:28:38.497 JupyterNotebookApp] Missing or misshapen translation settings schema:
    HTTP 404: Not Found (Schema not found: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/share/jupyter/lab/schemas/@jupyterlab/translation-extension/plugin.json)
[W 2023-11-01 17:28:38.498 ServerApp] 404 GET /lab/api/settings/@jupyter-notebook/application-extension:shell?1698856118476 (127.0.0.1): Schema not found: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/share/jupyter/lab/schemas/@jupyter-notebook/application-extension/shell.json
[W 2023-11-01 17:28:38.498 JupyterNotebookApp] wrote error: 'Schema not found: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/share/jupyter/lab/schemas/@jupyter-notebook/application-extension/shell.json'
    Traceback (most recent call last):
      File "/nix/store/r2xgr8bhsqp2kb7srw114k2s6wxgl0fh-python3.11-tornado-6.3.3/lib/python3.11/site-packages/tornado/web.py", line 1784, in _execute
        result = method(*self.path_args, **self.path_kwargs)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/r2xgr8bhsqp2kb7srw114k2s6wxgl0fh-python3.11-tornado-6.3.3/lib/python3.11/site-packages/tornado/web.py", line 3290, in wrapper
        return method(self, *args, **kwargs)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/hf0mxpbjfrnnc0inbcgja5qmms0qzac3-python3.11-jupyterlab_server-2.25.0/lib/python3.11/site-packages/jupyterlab_server/settings_handler.py", line 48, in get
        result, warnings = get_settings(
                           ^^^^^^^^^^^^^
      File "/nix/store/hf0mxpbjfrnnc0inbcgja5qmms0qzac3-python3.11-jupyterlab_server-2.25.0/lib/python3.11/site-packages/jupyterlab_server/settings_utils.py", line 370, in get_settings
        schema, version = _get_schema(schemas_dir, schema_name, overrides, labextensions_path)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/hf0mxpbjfrnnc0inbcgja5qmms0qzac3-python3.11-jupyterlab_server-2.25.0/lib/python3.11/site-packages/jupyterlab_server/settings_utils.py", line 47, in _get_schema
        raise web.HTTPError(404, notfound_error % path)
    tornado.web.HTTPError: HTTP 404: Not Found (Schema not found: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/share/jupyter/lab/schemas/@jupyter-notebook/application-extension/shell.json)
[W 2023-11-01 17:28:38.500 JupyterNotebookApp] 404 GET /lab/api/settings/@jupyter-notebook/application-extension:shell?1698856118476 (939c55d42acd4872be351aa39218b559@127.0.0.1) 9.39ms referer=http://localhost:8889/tree
[W 2023-11-01 17:28:38.500 JupyterNotebookApp] Missing or misshapen translation settings schema:
    HTTP 404: Not Found (Schema not found: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/share/jupyter/lab/schemas/@jupyterlab/translation-extension/plugin.json)
[W 2023-11-01 17:28:38.501 ServerApp] 404 GET /lab/api/settings/@jupyterlab/translation-extension:plugin?1698856118476 (127.0.0.1): Schema not found: /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/share/jupyter/lab/schemas/@jupyterlab/translation-extension/plugin.json
```

### Steps To Reproduce

`nix run .#jupyter-all`

### Expected behavior

Be able to use jupyter with the specified kernels.

### Screenshots
As jupyter appears in firefox :/ 
![image](https://github.com/NixOS/nixpkgs/assets/886074/e15e27f3-e940-494a-9ddb-dd7af19e8444)


### Additional context

It looks like we have a good basis in nixpkgs to build a local jupyenv. 
I am working on ihaskell improvements and I am not sure how to best test those but if I could do with native nixpkgs, that would be better than relying on jupyenv (maintained by the external  organization Tweag).

### Notify maintainers

@thomasjm 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nixos-unstable 0cbe9f69c234a7700596e943bfae7ef27a31b735
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264840
