From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Tue, 01 Apr 2025 14:32:43 +0000
Message-ID: <393885.c2769586703@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#issuecomment-2769586703
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah but patching `CppExtension` also doesn't work because then:

```
error: cycle detected in build of '/nix/store/1blqzljjza4dcklvhj0vgd868lha054p-python3.12-torch-2.5.1.drv' in the references of output 'dev' from output 'out'
```

So the class has to be in main output; and it can't refer to `dev`. So includes also have to be in the main output. Perhaps `cmake` files are different though.
