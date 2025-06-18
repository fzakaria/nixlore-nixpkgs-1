From: "powwu" <powwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc64fast-nvme: init at 1.2.0
Date: Wed, 18 Jun 2025 20:17:25 +0000
Message-ID: <411239.rc2155422979@nixpkgs.nixlore.dev>
In-Reply-To: <411239.rc2153554741@nixpkgs.nixlore.dev>
References: <411239@nixpkgs.nixlore.dev> <411239.rc2153554741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411239#discussion_r2155422979
X-GitHub-Login: powwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crc64fast-nvme/package.nix b/pkgs/by-name/cr/crc64fast-nvme/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "crc64fast-nvme";
> +    tag = finalAttrs.version;
> +    hash = "sha256-BEFdVspQU2exj6ndULCs0TfH7aIx/NvfUkTSL32bIPk=";
> +  };
> +
> +  postPatch = ''
> +    cp -L ${./Cargo.lock} Cargo.lock
> +    chmod 664 Cargo.lock

Nevermind, I fixed it. I needed to update the included Cargo.lock to use nix's cargo instead of the cargo I was using before.
