From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequin: init at 0.2.0
Date: Tue, 26 Nov 2024 19:25:22 +0000
Message-ID: <358034.rc1859117699@nixpkgs.nixlore.dev>
In-Reply-To: <358034.patch.cac396db249b@nixpkgs.nixlore.dev>
References: <358034@nixpkgs.nixlore.dev> <358034.patch.cac396db249b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358034#discussion_r1859117699
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequin/package.nix b/pkgs/by-name/se/sequin/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "charmbracelet";
> +    repo = "sequin";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-uXfpsrjkJ/qdzoaJXY4vJJPEgcnH7wwFvfHskmEK5VA=";
> +  };
> +
> +  vendorHash = "sha256-gdFmvLnf5xW7MKOlRueeoLDTCs7LgMtKiVHS0PAwomc=";

```suggestion
  vendorHash = "sha256-gdFmvLnf5xW7MKOlRueeoLDTCs7LgMtKiVHS0PAwomc=";

  ldflags = [
    "-X main.Version=${version}"
  ];
```
Makes [`--version`](https://nixos.org/manual/nixpkgs/unstable/#var-go-ldflags) work
