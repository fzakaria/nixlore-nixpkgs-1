From: "Goorzhel" <Goorzhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Thu, 20 Mar 2025 18:13:19 +0000
Message-ID: <288037.c2741294548@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-2741294548
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 3. [Enable](https://git.sr.ht/~goorzhel/nixos/tree/a806b38a14361e0eab2b1aca23f0b7d54e4c50f8/item/profiles/k3s/common/nvidia.nix#L27-40) CDI in `k3s`' bundled `containerd`.

If you use `k3s` from [unstable](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=k3s_1_31) and pull in 1.31.6, delete that hack or `containerd` will wordlessly exit 1. The newest 1.31 and 1.32 versions [bundle `containerd` 2.0](https://docs.k3s.io/release-notes/v1.32.X), which has CDI enabled by default.
