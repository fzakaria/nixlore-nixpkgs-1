From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312Packages.jupyterlab No module named ipykernel_launcher with nix shell
Date: Fri, 17 May 2024 17:15:46 +0000
Message-ID: <312487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312487
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I tried to test python312Packages.jupyterlab using nix shell I get this error (see logs below)

### Steps To Reproduce
1. `nix shell nixpkgs#python312Packages.jupyterlab`
2. `jupyter-lab --port=3456`
3. Start a new notebook and run `print("hello world")` in a cell.
4. Kernel cannot be started because `ipykernel_launcher` is missing?

**Expand Logs**
```
~ ❯ nix shell nixpkgs#python312Packages.jupyterlab
~ ❯ jupyter-lab --port=3456
[I 2024-05-17 22:34:03.884 ServerApp] jupyterlab | extension was successfully linked.
[I 2024-05-17 22:34:03.904 LabApp] JupyterLab extension loaded from /nix/store/6sxxdypl9ldbc1qgwqzsiy7qy75jqyh4-python3.12-jupyterlab-4.1.8/lib/python3.12/site-packages/jupyterlab
[I 2024-05-17 22:34:03.904 LabApp] JupyterLab application directory is /nix/store/6sxxdypl9ldbc1qgwqzsiy7qy75jqyh4-python3.12-jupyterlab-4.1.8/share/jupyter/lab
[I 2024-05-17 22:34:03.904 LabApp] Extension Manager is 'pypi'.
[I 2024-05-17 22:34:03.965 ServerApp] jupyterlab | extension was successfully loaded.
[I 2024-05-17 22:34:03.966 ServerApp] Serving notebooks from local directory: /home/rithvij
[I 2024-05-17 22:34:03.966 ServerApp] Jupyter Server 2.14.0 is running at:
[I 2024-05-17 22:34:03.966 ServerApp] http://localhost:3456/lab?token=806690df1a68d6abc5c176d03ad18d30aa81e0f8bc9856c5
[I 2024-05-17 22:34:03.966 ServerApp]     http://127.0.0.1:3456/lab?token=806690df1a68d6abc5c176d03ad18d30aa81e0f8bc9856c5
[I 2024-05-17 22:34:03.966 ServerApp] Use Control-C to stop this server and shut down all kernels (twice to skip confirmation).
[C 2024-05-17 22:34:05.326 ServerApp]

    To access the server, open this file in a browser:
        file:///home/rithvij/.local/share/jupyter/runtime/jpserver-198613-open.html
    Or copy and paste one of these URLs:
        http://localhost:3456/lab?token=806690df1a68d6abc5c176d03ad18d30aa81e0f8bc9856c5
        http://127.0.0.1:3456/lab?token=806690df1a68d6abc5c176d03ad18d30aa81e0f8bc9856c5
[W 2024-05-17 22:34:08.011 LabApp] Could not determine jupyterlab build status without nodejs
[W 2024-05-17 22:34:08.084 ServerApp] 404 GET /lsp/status?1715965448069 (61e4f29013db42c98906ac0ed912b06a@127.0.0.1) 12.46ms referer=http://localhost:3456/lab
[I 2024-05-17 22:34:08.967 ServerApp] Kernel started: c168de58-dde6-4c2b-b165-5606d68589ec
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:10.777 ServerApp] Creating new notebook in /Projects/notebooks
[I 2024-05-17 22:34:11.132 ServerApp] Kernel started: 9f7ee01a-a9be-4db4-bf13-7b4678e9d8d5
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:11.951 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (1/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:14.116 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (1/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:14.963 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (2/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:17.130 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (2/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:17.976 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (3/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:20.142 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (3/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:20.988 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (4/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:23.154 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (4/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:24.001 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (5/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[I 2024-05-17 22:34:26.167 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (5/5), new random ports
/nix/store/aav6i2sih47qjwz0shpl4mmpp877v16k-python3-3.12.3/bin/python3.12: No module named ipykernel_launcher
[W 2024-05-17 22:34:27.013 ServerApp] AsyncIOLoopKernelRestarter: restart failed
[W 2024-05-17 22:34:27.013 ServerApp] Kernel c168de58-dde6-4c2b-b165-5606d68589ec died, removing from map.
```
### Expected behavior
I am a nix beginner and have yet to learn nix so I couldn't test it with a shell.nix or something. But I assumed it should work with `nix shell ...`.

### Additional context
I have tried it in my nixos and another rhel 8 machine, both giving the same error.
I have tried `python311Packages.jupyerlab` as well as 312, both gave same error.
I have opted to use jupyenv.io temporarily.

### Notify maintainers
@natsukium (I don't know how to tag the whole jupyter.memebers defined in the nix file)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240511.062ca2a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/pfc56yr7y3wflvbgnrpscf2n1m4j3xd7-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312487
