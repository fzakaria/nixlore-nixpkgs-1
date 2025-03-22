From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: containerd crashes "failed to recover state: failed to get metadata for stored sandbox"
Date: Sat, 22 Mar 2025 18:20:50 +0000
Message-ID: <391969.c2745398535@nixpkgs.nixlore.dev>
In-Reply-To: <391969@nixpkgs.nixlore.dev>
References: <391969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391969#issuecomment-2745398535
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh wait i didn’t read your config carefully enough

your configuration uses the containerd bundled with k3s, not nixpkgs

you can however tell it to use external containerd if you set up containerd correctly

https://github.com/DarkKirb/nixos-config/blob/e41f5e81b7b1ea03697944ae04ef0ef57514f3c9/services/kubernetes/default.nix#L38-L61

 and then point k3s at that containerd

https://github.com/DarkKirb/nixos-config/blob/e41f5e81b7b1ea03697944ae04ef0ef57514f3c9/services/kubernetes/default.nix#L26-L28

not sure where i copied this from but it was probably some nixos wiki
