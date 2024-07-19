From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 22:13:40 +0000
Message-ID: <328519.rc1685048215@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1684995255@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1684995255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685048215
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/go.nix b/pkgs/by-name/en/encore/go.nix
> @@ -0,0 +1,87 @@
> [...]
> +          "s390x" = "s390x";
> +          "x86_64" = "amd64";
> +        }.${platform.parsed.cpu.name}
> +          or (throw "Unsupported system: ${platform.parsed.cpu.name}");
> +    in
> +    ''
> +      mkdir -p /tmp/.gobuild-cache
> +      GOCACHE=/tmp/.gobuild-cache go run . \

Apologies, I meant `$TMPDIR`.
