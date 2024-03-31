From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha-agent: init at 0.16.1
Date: Sun, 31 Mar 2024 19:42:26 +0000
Message-ID: <281278.rc1545791696@nixpkgs.nixlore.dev>
In-Reply-To: <281278.rc1545787433@nixpkgs.nixlore.dev>
References: <281278@nixpkgs.nixlore.dev> <281278.rc1545787433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281278#discussion_r1545791696
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  preCheck = ''
> +    rm ./pkg/monitor/myip_test.go

This test makes a request to get geoip data to test whether it works correctly. But we build it in the sandbox without network.
