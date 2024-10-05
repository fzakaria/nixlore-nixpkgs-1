From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buckets: init at 0.75.0
Date: Sat, 05 Oct 2024 13:39:38 +0000
Message-ID: <346573.rc1788597506@nixpkgs.nixlore.dev>
In-Reply-To: <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
References: <346573@nixpkgs.nixlore.dev> <346573.patch.5d6219c83ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346573#discussion_r1788597506
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckets/package.nix b/pkgs/by-name/bu/buckets/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  throwSystem = throw "Unsupported system: ${system}";
> +
> +  platform =
> +    {
> +      x86_64-linux = "amd64";
> +      aarch64-linux = "arm64";
> +    }
> +    .${system} or throwSystem;

this should probably be done with the `meta.broken` and/or `meta.platforms` attribute to ensure the it not being called with those systems accidentally instead of throwing.
