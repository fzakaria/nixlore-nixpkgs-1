From: "gaurang-ingale" <gaurang-ingale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix: microsoft-edge: msedge-sandbox hardened kernel
Date: Mon, 29 Jan 2024 23:24:22 +0000
Message-ID: <284843.c1915750904@nixpkgs.nixlore.dev>
In-Reply-To: <284843@nixpkgs.nixlore.dev>
References: <284843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284843#issuecomment-1915750904
X-GitHub-Login: gaurang-ingale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you getting the sandbox error to come up?. I’m not seeing it, I presume because it’s successfully setting up a user namespace

Thanks for the quick response.

#### For some background info on the issue:

##### It all started as follows:

- Kernel currently in use (from the nixos-23.11 GitHub Branch using flakes)
  - `linuxPackages_6_1_hardened`
- Edge Browser Package (also from the nixos-23.11 GitHub Branch using flakes)
- the normal linux kernel does not have any issues, as it does not apply hardening to unprivileged user namespaces.

##### I have since tried the following
- Use the microsoft-edge package from the unstable and master branch
- All other packages were used from the nixos-23.11 branch

##### Kernel Args
- `kernel.unprivileged_userns_clone` was NOT enabled
Reasoning: https://security.stackexchange.com/questions/209529/what-does-enabling-kernel-unprivileged-userns-clone-do

---

Setting the `setuid` flag on the msedge-sandbox file should solve the issue, but for some reason I cannot set the setuid flag using the chmod command. Probably because only the root user can set setuid flags on files? My supposed fix is therefore not really a fix for this issue.

---

Do you know how one could use [security.wrappers](https://search.nixos.org/options?channel=23.11&show=security.wrappers&from=0&size=50&sort=relevance&type=packages&query=security.wrappers) inside the mkDerivation of the microsoft-edge package?
