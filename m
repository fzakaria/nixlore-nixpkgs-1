From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Tue, 25 Jun 2024 12:09:27 +0000
Message-ID: <317333.c2188768987@nixpkgs.nixlore.dev>
In-Reply-To: <317333@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#issuecomment-2188768987
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you checked the host with a client ? I dont know any node consumer.

I had been using the original one I posted every day and it worked fine. We use it for a voice coding plugin (cursorless.nvim) we are building, which is still a PR [here](https://github.com/cursorless-dev/cursorless/pull/2256). Not sure of any other consumers either that are easier to test though.

BUT I just tested the version I had pushed that used `npmWorkspace` and it seems to be failing:


```bash
❯ type -p nvim
nvim is /home/aa/.nix-profile/bin/nvim
❯ cat /home/aa/.nix-profile/bin/nvim | grep exec
exec -a "$0" "/nix/store/ciga24j1nxi5g92jap6nyiqbhmn6qzrm-neovim-unwrapped-0.10.0/bin/nvim"  --cmd "lua vim.g.node_host_prog='/nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-node';vim.g.loaded_perl_provider=0;vim.g.loaded_python_provider=0;vim.g.python3_host_prog='/nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-python3';vim.g.ruby_host_prog='/nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-ruby'" --cmd "set packpath^=/nix/store/3y44frmagrsk57c66rnk1xzwqgnpczff-vim-pack-dir" --cmd "set rtp^=/nix/store/3y44frmagrsk57c66rnk1xzwqgnpczff-vim-pack-dir" -u /nix/store/6gly1ricnvj3vbglap7g18sn9ysx25fc-init.lua "$@" 
❯ ls -l /nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-node
lrwxrwxrwx - root  1  1月  1970  /nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-node -> /nix/store/5dkmvm9pbklz2li99fhy82dna94nxbz7-neovim-node-client-5.1.1-dev.0/bin/neovim-node-host
```

checkhealth:

```
provider.node: require("provider.node.health").check()

Node.js provider (optional) ~
- Node.js: v18.20.2
  
- Nvim node.js host: /nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-node
- ERROR Failed to run: node /nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-node --version
  - ADVICE:
    - Report this issue with the output of: 
    - node /nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-node --version
```

And if I manually run the above:

```
❯ node /nix/store/k3fgynd2bl5bpz9ky96j6jwg8jm2j6zs-neovim-0.10.0/bin/nvim-node --version
/nix/store/5dkmvm9pbklz2li99fhy82dna94nxbz7-neovim-node-client-5.1.1-dev.0/bin/neovim-node-host:2
exec "/nix/store/74a6mmrgxzcg9axl1gmdz3j2y1bjd13f-nodejs-20.12.2/bin/node"  /nix/store/5dkmvm9pbklz2li99fhy82dna94nxbz7-neovim-node-client-5.1.1-dev.0/lib/node_modules/neovim/./bin/cli.js "$@" 
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

SyntaxError: Unexpected string
    at internalCompileFunction (node:internal/vm:76:18)
    at wrapSafe (node:internal/modules/cjs/loader:1283:20)
    at Module._compile (node:internal/modules/cjs/loader:1328:27)
    at Module._extensions..js (node:internal/modules/cjs/loader:1422:10)
    at Module.load (node:internal/modules/cjs/loader:1203:32)
    at Module._load (node:internal/modules/cjs/loader:1019:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:128:12)
    at node:internal/main/run_main_module:28:49

Node.js v18.20.2
```

I've re-pushed the old version that doesn't use `npmWorkspace` and will investigate why it's broken, but also given this
version without `npmWorkspace` works fine, I'm happy to just use it for now.

fwiw the version not using `npmWorkspace`:

```
❯ type -p nvim
nvim is /home/aa/.nix-profile/bin/nvim
❯ cat /home/aa/.nix-profile/bin/nvim | grep exec
  exec -a "$0" "/nix/store/ciga24j1nxi5g92jap6nyiqbhmn6qzrm-neovim-unwrapped-0.10.0/bin/nvim"  --cmd "lua vim.g.node_host_prog='/nix/store/vvxsx
  g8cbad2d4c0dy5r0dlbs9649h1a-neovim-0.10.0/bin/nvim-node';vim.g.loaded_perl_provider=0;vim.g.loaded_python_provider=0;vim.g.python3_host_prog='
  /nix/store/vvxsxg8cbad2d4c0dy5r0dlbs9649h1a-neovim-0.10.0/bin/nvim-python3';vim.g.ruby_host_prog='/nix/store/vvxsxg8cbad2d4c0dy5r0dlbs9649h1a-
  neovim-0.10.0/bin/nvim-ruby'" --cmd "set packpath^=/nix/store/3y44frmagrsk57c66rnk1xzwqgnpczff-vim-pack-dir" --cmd "set rtp^=/nix/store/3y44fr
  magrsk57c66rnk1xzwqgnpczff-vim-pack-dir" -u /nix/store/6gly1ricnvj3vbglap7g18sn9ysx25fc-init.lua "$@" 
❯ ls -l /nix/store/vvxsxg8cbad2d4c0dy5r0dlbs9649h1a-neovim-0.10.0/bin/nvim-node
lrwxrwxrwx - root  1  1月  1970  /nix/store/vvxsxg8cbad2d4c0dy5r0dlbs9649h1a-neovim-0.10.0/bin/nvim-node -> /nix/store/qjlcq2jv6jgpqi9n6qxbzh1bgwnl487i-neovim-node-client-5.1.1-dev.0/bin/neovim-node-host
```

Then checkhealth:

```
Node.js provider (optional) ~
- Node.js: v18.20.2
  
- Nvim node.js host: /nix/store/vvxsxg8cbad2d4c0dy5r0dlbs9649h1a-neovim-0.10.0/bin/nvim-node
- OK Latest "neovim" npm/yarn/pnpm package is installed: 5.1.1-dev.0
```

Then I can use it with cursorless-neovim fine.
