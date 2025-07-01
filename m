From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdd: init at 0.2.0
Date: Tue, 01 Jul 2025 14:26:51 +0000
Message-ID: <421426.rc2177754958@nixpkgs.nixlore.dev>
In-Reply-To: <421426.rc2177001764@nixpkgs.nixlore.dev>
References: <421426@nixpkgs.nixlore.dev> <421426.rc2177001764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421426#discussion_r2177754958
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-Qeir6tY0Ws1cgY6yIrESeK9XEdI7Um66HDCSelgtIDU=";
> +
> +  subPackages = [ "cmd/daemon" ];
> +
> +  postInstall = ''
> +    mv $out/bin/daemon $out/bin/jdd

Hmm, I did do a look through, and got it building with this:
```nix
  GOFLAGS = [ "-o=bin/jdd" ];
```

But it does not rename it. I still see the final result at `./result/bin/daemon`.
