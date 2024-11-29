From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Fri, 29 Nov 2024 18:14:41 +0000
Message-ID: <359152.rc1863834932@nixpkgs.nixlore.dev>
In-Reply-To: <359152.rc1861811661@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.rc1861811661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1863834932
X-GitHub-Login: philiptaron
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

I like this suggestion a **lot** since it reduces the amount of moving pieces and doesn't duplicate the hook for dpkg.
