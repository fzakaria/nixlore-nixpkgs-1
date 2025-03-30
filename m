From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.ms-python.debugpy: [error] Activating extension ms-python.debugpy failed
Date: Sun, 30 Mar 2025 18:21:56 +0000
Message-ID: <394692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394692
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When starting vscode with this extension installed and looking at the output logs for extension hosts I see this error:

```
2025-03-30 10:19:27.431 [error] Activating extension ms-python.debugpy failed due to an error:
2025-03-30 10:19:27.431 [error] Error: EACCES: permission denied, mkdir '/Users/xxx_my_user_folder/.vscode/extensions/ms-python.debugpy/.noConfigDebugAdapterEndpoints'
	at Object.mkdirSync (node:fs:1373:26)
	at t.registerNoConfigDebug (/nix/store/kxzxsgzhajky2d6kwi8grw5250inqr23-vscode-extension-ms-python-debugpy-2025.4.1/share/vscode/extensions/ms-python.debugpy/dist/extension.js:2:849048)
	at t.registerDebugger (/nix/store/kxzxsgzhajky2d6kwi8grw5250inqr23-vscode-extension-ms-python-debugpy-2025.4.1/share/vscode/extensions/ms-python.debugpy/dist/extension.js:2:848056)
	at e.activate (/nix/store/kxzxsgzhajky2d6kwi8grw5250inqr23-vscode-extension-ms-python-debugpy-2025.4.1/share/vscode/extensions/ms-python.debugpy/dist/extension.js:2:1098040)
	at Ww.kb (file:///nix/store/47babdfsakdq3yiisl8wlp9xba38jv78-vscode-1.98.2/Applications/Visual%20Studio%20Code.app/Contents/Resources/app/out/vs/workbench/api/node/extensionHostProcess.js:116:15216)
	at Ww.jb (file:///nix/store/47babdfsakdq3yiisl8wlp9xba38jv78-vscode-1.98.2/Applications/Visual%20Studio%20Code.app/Contents/Resources/app/out/vs/workbench/api/node/extensionHostProcess.js:116:14923)
	at file:///nix/store/47babdfsakdq3yiisl8wlp9xba38jv78-vscode-1.98.2/Applications/Visual%20Studio%20Code.app/Contents/Resources/app/out/vs/workbench/api/node/extensionHostProcess.js:116:13081
	at async pw.n (file:///nix/store/47babdfsakdq3yiisl8wlp9xba38jv78-vscode-1.98.2/Applications/Visual%20Studio%20Code.app/Contents/Resources/app/out/vs/workbench/api/node/extensionHostProcess.js:112:13415)
	at async pw.m (file:///nix/store/47babdfsakdq3yiisl8wlp9xba38jv78-vscode-1.98.2/Applications/Visual%20Studio%20Code.app/Contents/Resources/app/out/vs/workbench/api/node/extensionHostProcess.js:112:13378)
	at async pw.l (file:///nix/store/47babdfsakdq3yiisl8wlp9xba38jv78-vscode-1.98.2/Applications/Visual%20Studio%20Code.app/Contents/Resources/app/out/vs/workbench/api/node/extensionHostProcess.js:112:12834
```

I noticed this being a problem as another extension (Databricks vscode plugin) stopped working due to this error as it depends on it. For reference the related Issue is: https://github.com/databricks/databricks-vscode/issues/1585


### Steps to reproduce

- Install extension
- Open vscode and a project
- Open terminal and click `output` tab
- on the right side there is a dropdown with `Task` to see error (see diagram below for dropdown)

![Image](https://github.com/user-attachments/assets/6e9a8424-5f06-409c-b419-ec15bebdaeba)

### Expected behaviour

debugpy extension activated with no error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I use home manager to install vscode and its extensions and I do have this setting set to true:

```
mutableExtensionsDir = true;
```


### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 24.3.0, macOS 15.3.2`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.18.5`
- nixpkgs: `/nix/store/pi33ahfj5bl93cq57j53bvndxvkn2ywb-source`


### Notify maintainers

@carlthome 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394692
