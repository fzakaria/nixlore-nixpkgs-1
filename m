From: "Dridus" <Dridus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.ms-vscode-remote.remote-ssh: `Resolver error: TypeError: Cannot read properties of undefined (reading 'ServerTransferFailed')`
Date: Tue, 08 Apr 2025 03:26:53 +0000
Message-ID: <396993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396993
X-GitHub-Login: Dridus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Since the VSCode 1.99 (March) update, the extension fails to connect to a remote. The log has an error during the attempt to obtain code-server: `Resolver error: TypeError: Cannot read properties of undefined (reading 'ServerTransferFailed')`

### Steps to reproduce

Install the `vscode-extensions.ms-vscode-remote.remote-ssh` extension and attempt to connect to an SSH remote.

### Expected behaviour

Successful connection to remote after downloading code-server etc.

### Screenshots

_No response_

### Relevant log output

```console
[23:13:42.736] Log Level: 1
[23:13:42.739] SSH Resolver called for "ssh-remote+lightbreaker.local", attempt 1
[23:13:42.742] remote.SSH.useLocalServer = true
[23:13:42.742] remote.SSH.useExecServer = true
[23:13:42.742] remote.SSH.bindHost = {}
[23:13:42.743] remote.SSH.path = 
[23:13:42.743] remote.SSH.configFile = 
[23:13:42.743] remote.SSH.useFlock = true
[23:13:42.743] remote.SSH.lockfilesInTmp = false
[23:13:42.744] remote.SSH.localServerDownload = auto
[23:13:42.744] remote.SSH.remoteServerListenOnSocket = false
[23:13:42.744] remote.SSH.defaultExtensions = []
[23:13:42.744] remote.SSH.defaultExtensionsIfInstalledLocally = []
[23:13:42.744] remote.SSH.loglevel = 1
[23:13:42.744] remote.SSH.enableDynamicForwarding = true
[23:13:42.744] remote.SSH.enableRemoteCommand = false
[23:13:42.744] remote.SSH.serverPickPortsFromRange = {}
[23:13:42.744] remote.SSH.serverInstallPath = {}
[23:13:42.744] remote.SSH.permitPtyAllocation = false
[23:13:42.744] remote.SSH.preferredLocalPortRange = undefined
[23:13:42.744] remote.SSH.useCurlAndWgetConfigurationFiles = false
[23:13:42.744] remote.SSH.experimental.chat = false
[23:13:42.744] remote.SSH.experimental.enhancedSessionLogs = true
[23:13:42.744] remote.SSH.httpProxy = {"*":""}
[23:13:42.744] remote.SSH.httpsProxy = {"*":""}
[23:13:42.748] VS Code version: 1.99.0
[23:13:42.748] Remote-SSH version: remote-ssh@0.119.0
[23:13:42.748] darwin arm64
[23:13:42.749] Found relevant configuration for host lightbreaker.local in JSON data
[23:13:42.749] SSH Resolver called for host: lightbreaker.local
[23:13:42.749] Setting up SSH remote "lightbreaker.local"
[23:13:42.752] Acquiring local install lock: /var/folders/2p/c09mr75s0n795lv2hr3417f40000gn/T/vscode-remote-ssh-c21787d4-install.lock
[23:13:42.753] Looking for existing server data file at /Users/ross/Library/Application Support/Code/User/globalStorage/ms-vscode-remote.remote-ssh/vscode-ssh-host-c21787d4-4437686ffebaf200fa4a6e6e67f735f3edf24ada-0.119.0-es/data.json
[23:13:42.753] No existing data file
[23:13:42.753] Using commit id "4437686ffebaf200fa4a6e6e67f735f3edf24ada" and quality "stable" for server
[23:13:42.753] Extensions to install: 
[23:13:42.755] Resolver error: TypeError: Cannot read properties of undefined (reading 'ServerTransferFailed')
	at t.serverInstallScript (/nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:50:42)
	at /nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:57:38214
	at async A (/nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:57:37245)
	at async /nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:57:13305
	at async P (/nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:57:11360)
	at async t.resolveWithLocalServer (/nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:57:12857)
	at async x (/nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:57:36177)
	at async t.resolve (/nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:57:40416)
	at async /nix/store/fypy621bmbnqzcq3srkyydab3qsq1w8i-vscode-extension-ms-vscode-remote-remote-ssh-0.119.0/share/vscode/extensions/ms-vscode-remote.remote-ssh/out/extension.js:57:328003
[23:13:42.757] TELEMETRY: {"eventName":"resolver","properties":{"osReleaseId":"","arch":"","askedPw":"0","askedPassphrase":"0","asked2fa":"0","askedHostKey":"0","remoteInConfigFile":"1","gotUnrecognizedPrompt":"0","dynamicForwarding":"1","localServer":"1","didLocalDownload":"0","installUnpackCode":"0","outcome":"failure","reason":"UnclassifiedError","exitCodeLabel":""},"measures":{"resolveAttempts":1,"isExecServer":0,"timing.totalResolveTime":15}}
[23:13:42.757] ------
```

### Additional context

```nix-repl> homeConfigurations.ross.pkgs.lib.version
"25.05.20250406.063dece"

nix-repl> homeConfigurations.ross.pkgs.vscode-extensions.ms-vscode-remote.remote-ssh.version
"0.118.0"

nix-repl> homeConfigurations.ross.pkgs.vscode-extensions.ms-vscode-remote.remote-ssh.src.url
"https://ms-vscode-remote.gallery.vsassets.io/_apis/public/gallery/publisher/ms-vscode-remote/extension/remote-ssh/0.118.0/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
```


### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.27.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/gjwd36xkjnqpkh24d0g8x83wyzrvk37j-nixpkgs/nixpkgs`

### Notify maintainers

@tbenst 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396993
