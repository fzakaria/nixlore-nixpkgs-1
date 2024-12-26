From: "devinrsmith" <devinrsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Minikube package docs missing
Date: Thu, 26 Dec 2024 22:58:25 +0000
Message-ID: <360062.c2563152873@nixpkgs.nixlore.dev>
In-Reply-To: <360062@nixpkgs.nixlore.dev>
References: <360062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360062#issuecomment-2563152873
X-GitHub-Login: devinrsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in a similar situation; I'd like to use minikube w/ the KVM driver. A little bit of debugging, it seems that the driver executable is dynamically linked

```
$ ~/.minikube/bin/docker-machine-driver-kvm2 version
Could not start dynamically linked executable: /home/devin/.minikube/bin/docker-machine-driver-kvm2
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

which is causing the error log OP has shown.
