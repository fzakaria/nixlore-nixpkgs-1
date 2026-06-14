From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sun, 14 Jun 2026 23:13:59 +0000
Message-ID: <400845.rc3410412798@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.988d274a1cb5@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.988d274a1cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3410412798
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-federation-tester.nix b/nixos/modules/services/matrix/rust-federation-tester.nix
> @@ -0,0 +1,145 @@
> [...]
> +  configFile = "/run/rust-federation-tester/config.yaml";
> +  commonServiceConfig = {
> +    DynamicUser = true;
> +    RuntimeDirectory = "rust-federation-tester";
> +    RuntimeDirectoryPreserve = true;
> +    StateDirectory = "rust-federation-tester";
> +    User = "rust-federation-tester";
> +    WorkingDirectory = "%t/rust-federation-tester";

I feel like `/var/lib/rust-federation-tester` is better suited as working directory than `/run/rust-federation-test`. What made you pick `%t` over `%S`?
