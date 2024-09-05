From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier: init at 1.2.3
Date: Thu, 05 Sep 2024 05:50:47 +0000
Message-ID: <339616.rc1744840565@nixpkgs.nixlore.dev>
In-Reply-To: <339616.rc1744743206@nixpkgs.nixlore.dev>
References: <339616@nixpkgs.nixlore.dev> <339616.rc1744743206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339616#discussion_r1744840565
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoHash = "sha256-9wAGUVYKz7+Q8y+dmay8pEZnv7PikzuAoas/h5T3sLE=";
> +
> +  nativeBuildInputs = [ protobuf ];
> +
> +  buildNoDefaultFeatures = stdenv.isMips;
> +  buildFeatures = lib.optional stdenv.isMips [ "mips" ] ++ lib.optional withQuic [ "quic" ];
> +
> +  doCheck = false; # tests failed due to heavy rely on network

Thx for your review! Almost all of the tests for this program rely heavily on the network or on the target host's device. E.g., if the target host does not support IPV6, all related tests will fail. I was able to pass the offline check on my host by skipping nearly half of the tests. but I'm not sure if it works on other hosts.
