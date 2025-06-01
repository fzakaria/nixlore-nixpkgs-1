From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 17:52:05 +0000
Message-ID: <408421.rc2119379650@nixpkgs.nixlore.dev>
In-Reply-To: <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119379650
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-X github.com/naggie/dsnet.VERSION=${version}"
> +    "-X github.com/naggie/dsnet.GIT_COMMIT=v${src.rev}"
> +  ];
> +
> +}

```suggestion
buildGoModule (finalAttrs: {
  pname = "dsnet";
  version = "0.8.1";

  src = fetchFromGitHub {
    owner = "naggie";
    repo = finalAttrs.pname;
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-CKDtILZMWFeSU5nTSguM2fi0BCFdvR2LqELIZ6LYOMk=";
  };

  meta = with lib; {
    description = "Fast command to manage a centralised wireguard VPN. Think wg-quick but quicker: key generation + address allocation";
    homepage = "https://github.com/naggie/dsnet";
    license = licenses.mit;
    platforms = platforms.linux;
    maintainers = with maintainers; [ naggie ];
  };

  vendorHash = "sha256-Q2Ipj9yZ+/GUBEmDvgwFLLww7EXnbvdvj/shGQnh1G8=";

  subPackages = [ "cmd" ];

  postInstall = ''
    mv $out/bin/cmd $out/bin/dsnet
  '';

  # The ldflags reduce the executable size by stripping some debug stuff.
  # The other variables are set so that the output of dsnet version shows the
  # git ref and the release version from github.
  # Ref <https://github.com/NixOS/nixpkgs/pull/87383#discussion_r432097657>
  ldflags = [
    "-w"
    "-s"
    "-X github.com/naggie/dsnet.VERSION=${finalAttrs.version}"
    "-X github.com/naggie/dsnet.GIT_COMMIT=v${finalAttrs.src.rev}"
  ];
})
```
It's a good practice to avoid `rec`.
