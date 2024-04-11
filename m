From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: init at 0.58.0
Date: Thu, 11 Apr 2024 15:26:02 +0000
Message-ID: <301313.c2049959244@nixpkgs.nixlore.dev>
In-Reply-To: <301313@nixpkgs.nixlore.dev>
References: <301313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301313#issuecomment-2049959244
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras can you try this version.
This is an older version that I did that for some reason didn't pass all the checks, and the errors seemed unrelated to my code and I decided to refactor it.

If this works, maybe you can help me fix the checks issues.

```

rucadi@Rucadi:~/vscode-remote-try-rust$ ./result/bin/devcontainer up --workspace-folder .
[2 ms] @devcontainers/cli 0.58.0. Node.js v20.11.1. linux 5.15.146.1-microsoft-standard-WSL2 x64.
[2179 ms] Start: Run: docker run --sig-proxy=false -a STDOUT -a STDERR --mount type=bind,source=/home/rucadi/vscode-remote-try-rust,target=/workspaces/vscode-remote-try-rust -l devcontainer.local_folder=/home/rucadi/vscode-remote-try-rust -l devcontainer.config_file=/home/rucadi/vscode-remote-try-rust/.devcontainer/devcontainer.json --cap-add SYS_PTRACE --security-opt seccomp=unconfined --entrypoint /bin/sh -l devcontainer.metadata=[{"id":"ghcr.io/devcontainers/features/common-utils:2"},{"id":"ghcr.io/devcontainers/features/git:1"},{"id":"ghcr.io/devcontainers/features/rust:1","capAdd":["SYS_PTRACE"],"securityOpt":["seccomp=unconfined"],"customizations":{"vscode":{"extensions":["vadimcn.vscode-lldb","mutantdino.resourcemonitor","rust-lang.rust-analyzer","tamasfe.even-better-toml","serayuzgur.crates"],"settings":{"files.watcherExclude":{"**/target/**":true}}}}},{"remoteUser":"vscode"},{"customizations":{"vscode":{"settings":{},"extensions":["streetsidesoftware.code-spell-checker"]}}}] vsc-vscode-remote-try-rust-3a2ecb214f2fddcb43bb6ae292a6e23e33d9b1e1bc806231e3b633fa49379fae-uid -c echo Container started
Container started
{"outcome":"success","containerId":"d60839fd341875c82f54e12f92668cb704860a5112c93b5f2d345687c7a85370","remoteUser":"vscode","remoteWorkspaceFolder":"/workspaces/vscode-remote-try-rust"}
rucadi@Rucadi:~/vscode-remote-try-rust$ docker ps
CONTAINER ID   IMAGE                                                                                             COMMAND                  CREATED          STATUS          PORTS     NAMES
d60839fd3418   vsc-vscode-remote-try-rust-3a2ecb214f2fddcb43bb6ae292a6e23e33d9b1e1bc806231e3b633fa49379fae-uid   "/bin/sh -c 'echo Co…"   12 seconds ago   Up 11 seconds             sharp_rhodes
```
