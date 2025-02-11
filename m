From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: fix memory usage bug, add test, update
Date: Tue, 11 Feb 2025 23:36:40 +0000
Message-ID: <381281.rc1951754542@nixpkgs.nixlore.dev>
In-Reply-To: <381281.patch.40f959785961@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev> <381281.patch.40f959785961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281#discussion_r1951754542
X-GitHub-Login: jerith666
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

this doesn't actually re-query the list of windows after the 20-second delay, so I don't think it tests what you want it to.
