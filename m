From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8852au: init at 70bdde2
Date: Mon, 01 Apr 2024 01:39:28 +0000
Message-ID: <279702.rc1545886674@nixpkgs.nixlore.dev>
In-Reply-To: <279702.patch.ac7cf005910f@nixpkgs.nixlore.dev>
References: <279702@nixpkgs.nixlore.dev> <279702.patch.ac7cf005910f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279702#discussion_r1545886674
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852au/default.nix b/pkgs/os-specific/linux/rtl8852au/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ bc nukeReferences ] ++ kernel.moduleBuildDependencies;
> +  hardeningDisable = [ "pic" "format" ];
> +
> +  postPatch = ''
> +    substituteInPlace ./Makefile \
> +      --replace /lib/modules/ "${kernel.dev}/lib/modules/" \

`--replace` is deprecated,

https://nixos.org/manual/nixpkgs/unstable/#fun-substitute-replace-fail
