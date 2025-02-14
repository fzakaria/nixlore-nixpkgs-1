From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: fix memory usage bug, add test, update
Date: Fri, 14 Feb 2025 17:40:22 +0000
Message-ID: <381281.rc1956512725@nixpkgs.nixlore.dev>
In-Reply-To: <381281.patch.40f959785961@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev> <381281.patch.40f959785961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281#discussion_r1956512725
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/test.nix b/pkgs/by-name/zo/zoom-us/test.nix
> @@ -0,0 +1,44 @@
> [...]
> +      for _ in {0..900} ; do
> +        if is_zoom_window_present ; then
> +          break
> +        fi
> +        sleep 1
> +      done
> +      # if libraries are missing, the window still appears,
> +      # but disappears again immediatelly; check for that too:

```suggestion
      # If libraries are missing, the window still appears,
      # but then disappears again immediately; check for that also.
```
