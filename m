From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Tue, 25 Jun 2024 12:26:29 +0000
Message-ID: <317333.c2188800411@nixpkgs.nixlore.dev>
In-Reply-To: <317333@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#issuecomment-2188800411
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah so when not using `npmWorkspace` the original symlink I do is:

```
ln -s $out/lib/node_modules/neovim/node_modules/.bin/neovim-node-host $out/bin
```

And `neovim-node-host` is a symlink to neovim package's `cli.js`:

```
lrwxrwxrwx - root  1  1月  1970  /nix/store/qjlcq2jv6jgpqi9n6qxbzh1bgwnl487i-neovim-node-client-5.1.1-dev.0/bin/neovim-node-host -> ../lib/node_modules/
neovim/packages/neovim/bin/cli.js
```

Whereas, `neovim-node-host` file built when using `npmWorkspace` ends up a wrapper script:

```
  #! /nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash -e
  exec "/nix/store/6g9n96qf1yx139xklnmy3v4xhjvjgsji-nodejs-20.12.2/bin/node"  /nix/store/ffsnqhzbrybkmncl2kvhd3gjsjjdpx27-node-client-5.1.1-dev.0/lib/node_modules/neovim/./bin/cli.js "$@" 
```

So I guess when using `npmWorkspace` I just need to replace `neovim-node-host` to point directly to the `cli.js` and not use the script. I'll run this past matrix again before I bother changing it though, as I worry I'll still be missing something otherwise.
