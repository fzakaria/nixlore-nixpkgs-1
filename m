From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 20:51:08 +0000
Message-ID: <388749.c2711794247@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711794247
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and we should probably add this test:
```nix
pkgs.runCommand "empty.bpf.o" {} ''
  touch empty.bpf.c
  ${pkgs.ecc}/bin/ecc-rs empty.bpf.c
  cp empty.bpf.o $out
'';
```
(does not work on current master)
