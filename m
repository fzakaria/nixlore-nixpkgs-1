From: "tiagolobocastro" <tiagolobocastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: remove unused input
Date: Fri, 26 Apr 2024 14:24:13 +0000
Message-ID: <300967.c2079499740@nixpkgs.nixlore.dev>
In-Reply-To: <300967@nixpkgs.nixlore.dev>
References: <300967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300967#issuecomment-2079499740
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais @vifino @Mic92 

Sorry to "steal" this PR, just wanted to ask a question related to this package.

I've updated my kernel recently and things started breaking:
> nvme_fabrics: found same hostid 7b562a4c-61e8-ef10-a994-047c16834e32 but different hostnqn nqn.2014-08.org.nvmexpress:uuid:7b562a4c-61e8-ef10-a994-047c16834e32

Here's a trace of the nvme connect:
```
openat(AT_FDCWD, "/nix/store/h51c3vl6kgrsgw9fmp0gwxnpqk3mnn55-nvme-cli-2.6/etc/nvme/config.json", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/h51c3vl6kgrsgw9fmp0gwxnpqk3mnn55-nvme-cli-2.6/run/nvme", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/70b0s9rzq5n9lvd4hspnwhnk46cvy3vr-libnvme-1.6/etc/nvme/hostnqn", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/sys/class/dmi/id/product_uuid", O_RDONLY|O_CLOEXEC) = 3
```

Is there a way to configure nvme-cli to use my /etc/hostnqn rather than the read only path on the nix-store?

Thanks!
