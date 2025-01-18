From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Sat, 18 Jan 2025 06:36:32 +0000
Message-ID: <373562.rc1920989463@nixpkgs.nixlore.dev>
In-Reply-To: <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1920989463
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags/bundle.nix b/pkgs/by-name/ag/ags/bundle.nix
> @@ -0,0 +1,90 @@
> [...]
> +          sed -i '1i #!${gjs}/bin/gjs -m' "${outBin}"
> +        fi
> +
> +        runHook postInstall
> +      '';
> +
> +    meta = (attrs.meta or { }) // {
> +      mainProgram = finalAttrs.pname;

This is a not very good assumption. mainProgram should be manually specified.
