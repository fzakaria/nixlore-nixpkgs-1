From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keep-sorted: init at 0.2.0
Date: Fri, 12 Jan 2024 18:20:25 +0000
Message-ID: <278549.rc1450788186@nixpkgs.nixlore.dev>
In-Reply-To: <278549.rc1441587158@nixpkgs.nixlore.dev>
References: <278549@nixpkgs.nixlore.dev> <278549.rc1441587158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278549#discussion_r1450788186
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "keep-sorted";
> +    rev = "v${version}";
> +    hash = "sha256-bCV0XcwgyFTORl/RF1BS7vsM8DmU0Wox3OIEuZBrwSs=";
> +  };
> +
> +  vendorHash = "sha256-yaeqfMAJbQdrqZ0uco6Y5T8vnfjlBJY4IQuGzZg3Ubw=";
> +
> +  CGO_ENABLED = "0";

> Tried it, doesn't work:
> 
> ```
> error: The ‘env’ attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping: CGO_ENABLED
> ```

Because the go builders set it on the derivation. That should be fixed.
