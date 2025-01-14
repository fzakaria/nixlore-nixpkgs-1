From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss: fails to install provided programs, but no error msg on build/nix-shell -p
Date: Tue, 14 Jan 2025 16:20:13 +0000
Message-ID: <373725.c2590420037@nixpkgs.nixlore.dev>
In-Reply-To: <373725@nixpkgs.nixlore.dev>
References: <373725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373725#issuecomment-2590420037
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They represent the same thing:

```nix
nix-repl> nss
«derivation /nix/store/7xanh3xdgiq4339k6gvkv7h1bzw7scqh-nss-3.101.2.drv»

nix-repl> nss.tools
«derivation /nix/store/7xanh3xdgiq4339k6gvkv7h1bzw7scqh-nss-3.101.2.drv»

nix-repl> nssTools
«derivation /nix/store/7xanh3xdgiq4339k6gvkv7h1bzw7scqh-nss-3.101.2.drv»

nix-repl> :b nss

This derivation produced the following outputs:
  dev -> /nix/store/sf1ymasnhp377g0kkb9imj9gn7y80bzv-nss-3.101.2-dev
  man -> /nix/store/hkzib2n3l9zpywqm51na1gp6cicvpih6-nss-3.101.2-man
  out -> /nix/store/00iwr69ba0hrxsg4xqghp87h7kphf5ya-nss-3.101.2
  tools -> /nix/store/khswnjidy2cm50rlxnyx1xxzql8818sn-nss-3.101.2-tools
```


`certutil` and other programs are in the `tools` drv output:

```console
$ ls -la /nix/store/khswnjidy2cm50rlxnyx1xxzql8818sn-nss-3.101.2-tools/bin | grep certutil
.r-xr-xr-x root nixbld 173 KB Wed Dec 31 19:00:01 1969 certutil
```
