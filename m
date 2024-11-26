From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins: init at 3.5.19
Date: Tue, 26 Nov 2024 22:02:30 +0000
Message-ID: <355505.rc1859281427@nixpkgs.nixlore.dev>
In-Reply-To: <355505.patch.616acf5388fb@nixpkgs.nixlore.dev>
References: <355505@nixpkgs.nixlore.dev> <355505.patch.616acf5388fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355505#discussion_r1859281427
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -0,0 +1,44 @@
> [...]
> +  mkPlugins {
> +    checksum = "sha256-SOW+J5D0YYz3uTYZUV5ScSY1Sg3Acm0hymLI9R+xQ9Y=";
> +    groovy = "sha256-/YPhyMzzKT3ncH1tYZA3hBV+KcnmB590e1//rt2mPu4=";
> +    migration = "sha256-DSkrtrySoi5Y0EFhIDqkZ64eQQGgdWRKNHy9IKLTQr8=";
> +    prometheus = "sha256-gEomMIxJBC9y1Z3V4X/nrbXAwufYH+4uCZAdOBjDuo4=";
> +    swagger = "sha256-qOADxWfCYw8xOE26+povSyRpiPs6u3q9Ro2XK7VAlJY=";
> +  }
> +)

```suggestion
      )
    ) { };
  }
  // lib.mapAttrs (name: hash: self.fetchPlugin { inherit name hash; }) {
    checksum = "sha256-SOW+J5D0YYz3uTYZUV5ScSY1Sg3Acm0hymLI9R+xQ9Y=";
    groovy = "sha256-/YPhyMzzKT3ncH1tYZA3hBV+KcnmB590e1//rt2mPu4=";
    migration = "sha256-DSkrtrySoi5Y0EFhIDqkZ64eQQGgdWRKNHy9IKLTQr8=";
    prometheus = "sha256-gEomMIxJBC9y1Z3V4X/nrbXAwufYH+4uCZAdOBjDuo4=";
    swagger = "sha256-qOADxWfCYw8xOE26+povSyRpiPs6u3q9Ro2XK7VAlJY=";
  };
}
```
