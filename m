From: "alex-fu27" <alex-fu27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` fails with `Out of memory: Killed process...`
Date: Fri, 01 Dec 2023 07:57:52 +0000
Message-ID: <271280.c1835639938@nixpkgs.nixlore.dev>
In-Reply-To: <271280@nixpkgs.nixlore.dev>
References: <271280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271280#issuecomment-1835639938
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what is visible on the screen here: It is happening while building a package. So I suspect that the compilation process is using too much memory. The default for nix is to run multiple build processes at the same time. I would now check with `htop` on another terminal how many processors and how much memory is utilized during the build, to see if that is indeed the problem. Then look into [Tuning Cores and Jobs](https://nixos.org/manual/nix/stable/advanced-topics/cores-vs-jobs.html#tuning-cores-and-jobs) in the Nix manual: you can for example set
```
nix.settings = { 
    max-jobs = 1;
    cores = 1;
};
```
in your NixOS configuration, to run one process at once. Beware that this only applies if you get the system to successfully build once with that configuration.
