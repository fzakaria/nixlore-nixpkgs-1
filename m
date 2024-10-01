From: "sigilnaut" <sigilnaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Tue, 01 Oct 2024 04:52:51 +0000
Message-ID: <342082.c2384783512@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2384783512
X-GitHub-Login: sigilnaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good visual bandage, but not sure if it will restore bootup speed. Also there's definitely a better way of setting initrd environment variables.

```
boot.initrd.preLVMCommands = ''
  export LVM_SUPPRESS_FD_WARNINGS=1
'';
```
