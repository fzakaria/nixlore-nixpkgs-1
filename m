From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Thu, 15 Feb 2024 06:11:39 +0000
Message-ID: <288790.rc1490455810@nixpkgs.nixlore.dev>
In-Reply-To: <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1490455810
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  nodes = {
> +
> +    etcd = { ... }: {
> +      services.etcd = {
> +        enable = true;
> +        openFirewall = true;
> +        listenClientUrls = [ "http://192.168.1.1:2379" "http://127.0.0.1:2379" ];

Listening to 0.0.0.0 won't be better?
