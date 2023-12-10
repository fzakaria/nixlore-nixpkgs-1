From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: cleanup post #256324
Date: Sun, 10 Dec 2023 01:13:27 +0000
Message-ID: <271217.c1848803789@nixpkgs.nixlore.dev>
In-Reply-To: <271217@nixpkgs.nixlore.dev>
References: <271217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271217#issuecomment-1848803789
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Recover `cudaPackages = recurseIntoAttrs cudaPackages_XX` so that cuda components appear on search.nixos.org again. Was `recurseIntoAttrs` removed accidentally?
- [ ] Ensure that `attrNames cudaPackages` can be evaluated without evaluating the attribute values. In particular, [`cudaPackages ? nccl`](https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1848415550) on darwin shouldn't even be reaching the `throw` in `cudaFlags`
- [ ] We also shouldn't `throw` probably
