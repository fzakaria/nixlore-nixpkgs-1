From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: init at 0.58.0
Date: Thu, 11 Apr 2024 15:49:11 +0000
Message-ID: <301313.c2050005992@nixpkgs.nixlore.dev>
In-Reply-To: <301313@nixpkgs.nixlore.dev>
References: <301313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301313#issuecomment-2050005992
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras  Copying the scripts folder to libexec worked, got go container running, can you test it?
```
rucadi@Rucadi:~/vscode-remote-try-go$ ./result/bin/devcontainer up  --workspace-folder .
[1 ms] @devcontainers/cli 0.58.0. Node.js v20.11.1. linux 5.15.146.1-microsoft-standard-WSL2 x64.
[60684 ms] Start: Run: docker run --sig-proxy=false -a STDOUT -a STDERR --mount type=bind,source=/home/rucadi/vscode-remote-try-go,target=/workspaces/vscode-remote-try-go -l devcontainer.local_folder=/home/rucadi/vscode-remote-try-go -l devcontainer.config_file=/home/rucadi/vscode-remote-try-go/.devcontainer/devcontainer.json --init --cap-add SYS_PTRACE --security-opt seccomp=unconfined --entrypoint /bin/sh -l devcontainer.metadata=[{"id":"ghcr.io/devcontainers/features/common-utils:2"},{"id":"ghcr.io/devcontainers/features/git:1"},{"id":"ghcr.io/devcontainers/features/go:1","init":true,"capAdd":["SYS_PTRACE"],"securityOpt":["seccomp=unconfined"],"customizations":{"vscode":{"extensions":["golang.Go"]}}},{"id":"ghcr.io/devcontainers/features/node:1","customizations":{"vscode":{"extensions":["dbaeumer.vscode-eslint"]}}},{"customizations":{"vscode":{"settings":{"go.toolsManagement.checkForUpdates":"local","go.useLanguageServer":true,"go.gopath":"/go"},"extensions":["golang.Go"]}},"remoteUser":"vscode"},{"customizations":{"vscode":{"settings":{},"extensions":["streetsidesoftware.code-spell-checker"]}},"portsAttributes":{"9000":{"label":"Hello Remote World","onAutoForward":"notify"}}}] vsc-vscode-remote-try-go-1e8f635eb937962d232785b5335359d3eaea1fb45269cf7c4ae24bbfb145c935-uid -c echo Container started
Container started
{"outcome":"success","containerId":"f9f5c39363028ec688bc3f48c085650ee2a7c7419c2cdaaea7e9c2fe5b5a5f46","remoteUser":"vscode","remoteWorkspaceFolder":"/workspaces/vscode-remote-try-go"}
rucadi@Rucadi:~/vscode-remote-try-go$ 
```
