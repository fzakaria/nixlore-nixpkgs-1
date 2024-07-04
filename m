From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.google-ai-generativelanguage: 0.6.5 -> 0.6.6
Date: Thu, 04 Jul 2024 08:36:08 +0000
Message-ID: <322994.c2208419718@nixpkgs.nixlore.dev>
In-Reply-To: <322994@nixpkgs.nixlore.dev>
References: <322994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322994#issuecomment-2208419718
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I can’t seem to reproduce this, it seems to build on my `x86_64-linux`:

```sh
[nix-shell:~/.cache/nixpkgs-review/pr-322994-1/nixpkgs]$ nix build .#open-webui --print-out-paths
/nix/store/7cvr6qlyj0mcrji4pq1yfcx7fpf7h9r5-open-webui-0.3.7

[nix-shell:~/.cache/nixpkgs-review/pr-322994-1/nixpkgs]$ nix build .#python311Packages.google-ai-generativelanguage --print-out-paths
/nix/store/k3kjcrhz4asbbc8b4a4h4f180i1cw8z6-python3.11-google-ai-generativelanguage-0.6.6
```

Edit: add nix-info:
```sh
[nix-shell:~/.cache/nixpkgs-review/pr-322994-1/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kjhgwsnn7wkacncxhrcgc4mx0v82kbdf-nix-info
copying path '/nix/store/kjhgwsnn7wkacncxhrcgc4mx0v82kbdf-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/home/shivaraj/.cache/nixpkgs-review/pr-322994-1/nixpkgs`
 ```
