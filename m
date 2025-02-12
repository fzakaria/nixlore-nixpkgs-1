From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: fix memory usage bug, add test, update
Date: Wed, 12 Feb 2025 19:45:13 +0000
Message-ID: <381281.rc1953299334@nixpkgs.nixlore.dev>
In-Reply-To: <381281.rc1951754542@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev> <381281.rc1951754542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281#discussion_r1953299334
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/test.nix b/pkgs/by-name/zo/zoom-us/test.nix
> @@ -0,0 +1,41 @@
> [...]
> +          break
> +        fi
> +        sleep 1
> +      done
> +      # if libraries are missing, the window still appears,
> +      # but disappears again immediatelly; check for that too:
> +      sleep 20
> +      grep -q "Zoom Workplace" window-names

Damn!  You're right, @jerith666 .  I hope I fixed it now.

P.S. Thanks for spotting this!
