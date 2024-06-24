From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 08:00:09 +0000
Message-ID: <321521.rc1650528863@nixpkgs.nixlore.dev>
In-Reply-To: <321521.rc1650482620@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.rc1650482620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650528863
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "SamsungDS";
> +    repo = "vmctl";
> +    rev = "5b6b7084b8cba06b474c0e020df965237f2c832c";
> +    sha256 = "sha256-yDgaY2RJXBjWkMSQb4JaJzMGLFzowfOGixSRzzv2iIk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    bash

That would mean it's not native (i.e. if you were cross building from x64 to arm64, you'd want to end up with the arm64 bash, not the x64 one), and it also happens to get fixed by default in the `fixupPhase` where there is a script that replaces the shebangs with nix-specific ones. You can probably just drop it :)
