From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 18:50:27 +0000
Message-ID: <379731.rc2121923317@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2121809334@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2121809334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121923317
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix

Okay I found it.

```
❯  tree $(nix build nixpkgs#gcr_4.out --print-out-paths)/lib   
/nix/store/fqjahhkkmppv0yj540q4qx1axs0myfj4-gcr-4.4.0.1/lib
├── girepository-1.0
│   ├── Gck-2.typelib
│   └── Gcr-4.typelib
├── libgck-2.so -> libgck-2.so.2
├── libgck-2.so.2 -> libgck-2.so.2.4.0
├── libgck-2.so.2.4.0
├── libgcr-4.so -> libgcr-4.so.4
├── libgcr-4.so.4 -> libgcr-4.so.4.4.0
├── libgcr-4.so.4.4.0
└── systemd
    └── user -> ../../share/systemd/user

4 directories, 8 files
```

```
❯  cat /nix/store/fqjahhkkmppv0yj540q4qx1axs0myfj4-gcr-4.4.0.1/lib/systemd/user/gcr-ssh-agent.service 
[Unit]
Description=GCR ssh-agent wrapper

Requires=gcr-ssh-agent.socket

[Service]
Type=simple
StandardError=journal
Environment=SSH_AUTH_SOCK=%t/gcr/ssh
ExecStart=/nix/store/fqjahhkkmppv0yj540q4qx1axs0myfj4-gcr-4.4.0.1/libexec/gcr-ssh-agent --base-dir %t/gcr
Restart=on-failure

[Install]
Also=gcr-ssh-agent.socket
WantedBy=default.target
```
