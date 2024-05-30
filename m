From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: update version flag to match upstream
Date: Thu, 30 May 2024 17:24:58 +0000
Message-ID: <315725.c2140371510@nixpkgs.nixlore.dev>
In-Reply-To: <315725@nixpkgs.nixlore.dev>
References: <315725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315725#issuecomment-2140371510
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey! the problem happens when I'm on a system with no `kubeconfig` (like OfBorg) -- this is what it returns for both of those:
```
❯ kubectl-gadget version   
FATA[0000] Searching for running Inspektor Gadget instances: Get "http://localhost:8080/apis/apps/v1/daemonsets?fieldSelector=metadata.name%3Dgadget&labelSelector=k8s-app%3Dgadget": dial tcp [::1]:8080: connect: connection refused 
❯ kubectl-gadget --version
FATA[0000] Searching for running Inspektor Gadget instances: Get "http://localhost:8080/apis/apps/v1/daemonsets?fieldSelector=metadata.name%3Dgadget&labelSelector=k8s-app%3Dgadget": dial tcp [::1]:8080: connect: connection refused 
```

it doesn't need an Inspektor Gadget server installed in the cluster to work, but as far as I can tell, it does not work if there is no cluster API to connect to.
