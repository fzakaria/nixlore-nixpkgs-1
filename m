From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Fri, 19 Jun 2026 14:35:42 +0000
Message-ID: <400845.rc3443124329@nixpkgs.nixlore.dev>
In-Reply-To: <400845.rc3410412798@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.rc3410412798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3443124329
X-GitHub-Login: Ma27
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

My laziness: the software currently expects config.yaml to be in your cwd.
