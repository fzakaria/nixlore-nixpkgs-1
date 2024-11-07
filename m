From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Thu, 07 Nov 2024 06:52:36 +0000
Message-ID: <354029.rc1832145469@nixpkgs.nixlore.dev>
In-Reply-To: <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1832145469
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -0,0 +1,71 @@
> [...]
> +    attr: str
> +
> +    def __str__(self) -> str:
> +        return f"{self.path}#{self.attr}"
> +
> +    @staticmethod
> +    def parse(flake_str: str) -> Flake:
> +        m = re.match(r"^(?P<path>[^\#]*)\#?(?P<attr>[^\#\"]*)$", flake_str)

Extract the regex to a constant, and wrap it within `re.compile`
