From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Thu, 28 Nov 2024 09:27:31 +0000
Message-ID: <359152.rc1861811661@nixpkgs.nixlore.dev>
In-Reply-To: <359152.patch.bdeea0ad9e8a@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.patch.bdeea0ad9e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1861811661
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdeb/default.nix b/pkgs/build-support/fetchdeb/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      done
> +
> +      # Step 3: Fix permissions
> +      find $out -exec chmod ugo+rX {} +
> +      find $out -exec chmod ugo-ws {} +
> +    '';
> +  }
> +)

Just switching to fetchzip and adding dpkg to nativeBuildInputs should work.

```suggestion
fetchzip (
  args
  // {
    inherit name;
    nativeBuildInputs = [ dpkg ];
  }
)
```
