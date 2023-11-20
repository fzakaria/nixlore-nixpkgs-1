From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-actions-runner: 3.0.1 -> 3.1.0
Date: Mon, 20 Nov 2023 08:45:15 +0000
Message-ID: <266500.c1818470547@nixpkgs.nixlore.dev>
In-Reply-To: <266500@nixpkgs.nixlore.dev>
References: <266500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266500#issuecomment-1818470547
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is anyone able to run an action within a container? For example with this action:

```
name: Deploy Systems

on:
  push:
    branches:
      - main

jobs:
  deploy:
    runs-on: self-hosted
    container: 
      image: nixos/nix:latest

    steps:
    - name: Setup SSH Key
      run: |
        mkdir -p ~/.ssh
        echo "${{ secrets.DEPLOYRS_KEY }}" > ~/.ssh/id_rsa
        chmod 600 ~/.ssh/id_rsa
        ssh-keyscan -H [hostname] >> ~/.ssh/known_hosts
      env:
        DEPLOYRS_KEY: ${{ secrets.DEPLOYRS_KEY }}

    - name: Checkout Repository
      uses: https://github.com/actions/checkout@v3

    - name: Install deploy-rs
      run: |
        nix-shell -p deploy-rs

    - name: Deploy Infrastructure
      run: |
        deploy infra/nix/systems/manjiro
```

i'm getting this error on the "setup job" phase

```
 🐳  docker run image=nixos/nix:latest platform= entrypoint=["/bin/sleep" "10800"] cmd=[]
Starting container: 8606995fe7353a098bb6eec2a5295b0254413887b4b55d367f612cc133edd4bd
failed to start container: Error response from daemon: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: exec: "/bin/sleep": stat /bin/sleep: no such file or directory: unknown
```
Is there a way to link it to the binary its expecting? will this require an upstream patch?
