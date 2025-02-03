From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-container-registry: Add workaround for failing upstream tests
Date: Mon, 03 Feb 2025 20:18:56 +0000
Message-ID: <379093.rc1939972577@nixpkgs.nixlore.dev>
In-Reply-To: <379093.rc1939936572@nixpkgs.nixlore.dev>
References: <379093@nixpkgs.nixlore.dev> <379093.rc1939936572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379093#discussion_r1939972577
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
> @@ -19,6 +19,11 @@ buildGoModule rec {
> [...]
> +  env = {
> +    # required for go test
> +    AZURE_DRIVER_VERSION = "azure_v2";
> +  };
> +
>    postPatch = ''
>      # Disable flaky inmemory storage driver test
>      rm registry/storage/driver/inmemory/driver_test.go

I'd suggest doing a follow up PR once we have working release branches again.
