From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plumber: init at 2.5.2
Date: Thu, 21 Dec 2023 13:51:57 +0000
Message-ID: <274767.rc1434103706@nixpkgs.nixlore.dev>
In-Reply-To: <274767.rc1428863856@nixpkgs.nixlore.dev>
References: <274767@nixpkgs.nixlore.dev> <274767.rc1428863856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274767#discussion_r1434103706
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plumber/package.nix b/pkgs/by-name/pl/plumber/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "streamdal";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-ftXLipJQjRdOSNO56rIRfAKKU0kHtAK85hgcT3nYOKA=";
> +  };
> +
> +  vendorHash = null;
> +  doCheck = false; # connection tests create a config file in user home directory which fails in the sandbox

can enable tests and set HOME  like this:
```nix
  preCheck = ''
    export HOME="$(mktemp -d)"
  '';
```
