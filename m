From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Mon, 22 Dec 2025 09:35:01 +0000
Message-ID: <350065.rc2639259596@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.59406af63f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2639259596
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shoko.nix b/nixos/tests/shoko.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +  testScript = ''
> +    machine.wait_for_unit("shoko.service")
> +    machine.wait_for_open_port(8111)
> +    machine.succeed("curl --fail http://localhost:8111")
> +  '';
> +
> +  meta.maintainers = with lib.maintainers; [ diniamo nanoyaki ];

```suggestion
  meta.maintainers = with lib.maintainers; [
    diniamo
    nanoyaki
  ];
```
