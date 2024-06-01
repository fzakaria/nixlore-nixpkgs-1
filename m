From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Sat, 01 Jun 2024 15:12:47 +0000
Message-ID: <298527.c2143482138@nixpkgs.nixlore.dev>
In-Reply-To: <298527@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#issuecomment-2143482138
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/260562089 and https://hydra.nixos.org/build/260494209, but https://hydra.nixos.org/build/260624373 and https://hydra.nixos.org/build/260446230 still fails with new errors

I think disabling `first_run_prompt_accept` on x86_64-darwin also makes sense, consider `stdenv.isDarwin`. 

I don't understand why aarch64-linux is looking for what to me seems like a cross linker:
```
error: linker `aarch64-linux-gnu-gcc` not found
```
