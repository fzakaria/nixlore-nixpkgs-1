From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc64fast-nvme: init at 1.2.0
Date: Tue, 29 Jul 2025 10:40:50 +0000
Message-ID: <411239.rc2239359083@nixpkgs.nixlore.dev>
In-Reply-To: <411239.rc2153554741@nixpkgs.nixlore.dev>
References: <411239@nixpkgs.nixlore.dev> <411239.rc2153554741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411239#discussion_r2239359083
X-GitHub-Login: phanirithvij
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

@powwu do you remember how you fixed this issue?

Edit: I was using `cargo generate-lockfile` in the master branch instead of the specific release tag.
