From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 16 Sep 2025 13:20:08 +0000
Message-ID: <398587.rc2352491985@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2348887890@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2348887890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2352491985
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +in
> +{
> +  imports = [
> +    ./service.nix
> +    ./settings.nix
> +    ./zone.nix
> +  ];

I don't see the issue. Are you worried about the actual paths being incorrect (they're in the same `firewalld` directory, so I think that's fine) or the module location (`_file`) being incorrect (it won't be, because relative path expressions are always coerced to absolute path values).
