From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wavebox: 10.124.17-2 -> 10.127.10-2
Date: Thu, 11 Jul 2024 10:29:42 +0000
Message-ID: <324822.rc1673789297@nixpkgs.nixlore.dev>
In-Reply-To: <324822.rc1672176590@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev> <324822.rc1672176590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822#discussion_r1673789297
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,94 +1,153 @@
> [...]
> +      logo_output_prefix="$out/share/icons/hicolor"
> +      logo_output_path="$logo_output_prefix/''${icon_size}x''${icon_size}/apps"
> +      mkdir -p "$logo_output_path"
> +      mv "$icon_file" "$logo_output_path/$appname.png"
> +    done
> +
> +    makeWrapper "$out/share/wavebox.io/$appname/$appname" "$exe" \
> +      --prefix LD_LIBRARY_PATH : "$rpath" \

Thanks for the detailed review and suggestions :bow: 

From v10.x onwards, Wavebox switched from an Electron app to a Chromium-derived browser. There were a number of issues regarding GPU acceleration in the packaging as a result of this change.

I reworked the Wavebox package based on a pretty much carbon copy of the Google Chrome package in Nixpkgs. Doing so resolved all the issues related to Wavebox finding GL-related libraries.

The use of `LD_LIBRARY_PATH` comes from the Google Chrome package. I have not investigated if it is required or if an alternative approach is suitable.
