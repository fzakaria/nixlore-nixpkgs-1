From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 07:27:10 +0000
Message-ID: <321521.rc1650484253@nixpkgs.nixlore.dev>
In-Reply-To: <321521.patch.afd9d6012029@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.patch.afd9d6012029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650484253
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "vmctl";
> +    rev = "5b6b7084b8cba06b474c0e020df965237f2c832c";
> +    sha256 = "sha256-yDgaY2RJXBjWkMSQb4JaJzMGLFzowfOGixSRzzv2iIk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    bash
> +    shellcheck

Looking at the upstream `Makefile`, it seems like this is used in the `check` target, which I think is built during our `checkPhase`. Maybe it would fit better in `nativeCheckInputs`?
