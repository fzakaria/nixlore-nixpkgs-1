From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deeptools interferes with jupyter lab (problem with propagated inputs?)
Date: Tue, 17 Oct 2023 03:48:31 +0000
Message-ID: <261552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261552
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Jupyter Lab kernels fail to start, but only when deeptools is installed.

### Steps To Reproduce

Here'a flake.nix
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
      };
    in
    {
      devShells.default = with pkgs; mkShell {
        packages = [
          pkgs.nodejs
          pkgs.python311
          pkgs.python311Packages.jupyterlab

          # pkgs.deeptools
        ];
      };
    });
}
```

Steps to reproduce the behavior:
1. Run `nix develop`
2. Run `jupyter lab`
3. Create a code cell with something like:
```python3
print("hi")
```
4. Run it and notice that it prints `hi`
5. Rejoyce, it's working
6. Stop jupyter lab
7. Exit the devShell
8. Uncomment the reference to deeptools
9. Repeat from step 1
10. Notice that this time, the kernel never comes up

### Expected behavior
Jupyter Lab should work whether or not deeptools is installed

### Logs
The jupyter labs logs do not exactly contain a smoking gun:

```
[E 2023-10-16 20:59:46.166 ServerApp] Uncaught exception GET /api/kernels/ec555597-a181-40e4-8548-b237c147b230/channels?session_id=b4394471-5548-47bb-8ec4-889546d9f5db (127.0.0.1)
    HTTPServerRequest(protocol='http', host='localhost:8888', method='GET', uri='/api/kernels/ec555597-a181-40e4-8548-b237c147b230/channels?session_id=b4394471-5548-47bb-8ec4-889546d9f5db', version='HTTP/1.1', remote_ip='127.0.0.1')
    Traceback (most recent call last):
      File "/nix/store/8vbhki9i0s7cfylinpznxm680p477gl2-python3.11-tornado-6.3.3/lib/python3.11/site-packages/tornado/web.py", line 1786, in _execute
        result = await result
                 ^^^^^^^^^^^^
      File "/nix/store/qlvmpxhkcwxrp3i5jlmvpm8wf4jyqk49-python3.11-jupyter-server-2.7.3/lib/python3.11/site-packages/jupyter_server/services/kernels/websocket.py", line 64, in get
        await self.pre_get()
      File "/nix/store/qlvmpxhkcwxrp3i5jlmvpm8wf4jyqk49-python3.11-jupyter-server-2.7.3/lib/python3.11/site-packages/jupyter_server/services/kernels/websocket.py", line 59, in pre_get
        await self.connection.prepare()
      File "/nix/store/qlvmpxhkcwxrp3i5jlmvpm8wf4jyqk49-python3.11-jupyter-server-2.7.3/lib/python3.11/site-packages/jupyter_server/services/kernels/connection/channels.py", line 312, in prepare
        raise TimeoutError(msg)
    TimeoutError: Kernel never reached an 'alive' state.
```

### Additional context

I think that this problem is similar to the one solved here: https://github.com/NixOS/nixpkgs/pull/235123

Here is a workaround:

```nix
  ...
  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      overlay = self: super: {
        deeptools = super.deeptools.overrideAttrs (oldAttrs: {
          postFixup = oldAttrs.postFixup or "" + ''
            rm $out/nix-support/propagated-build-inputs
          '';
        });
      };
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ overlay ];
      };
  ...
```

I can't be sure that `$out/nix-support/propagated-build-inputs` didn't break something, but the tool I need, `bamCoverage` seems to work.

### Notify maintainers

@scalavision 

### Metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230911.3a2786e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261552
