From: "luigifab" <luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Thu, 19 Jun 2025 07:46:55 +0000
Message-ID: <417475.rc2156369098@nixpkgs.nixlore.dev>
In-Reply-To: <417475.rc2155419588@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.rc2155419588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2156369098
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
> @@ -29,23 +32,54 @@ stdenv.mkDerivation rec {
> [...]
> +            code=`basename "$$file" .po`
> +            mkdir -p locale-$$gtk/$$code/LC_MESSAGES/
> +            msgfmt src/po/$$code.po -o locale-$$gtk/$$code/LC_MESSAGES/awf-$$gtk.mo
> +            install -Dpm 644 locale-$$gtk/$$code/LC_MESSAGES/awf-$$gtk.mo $out/share/locale/$$code/LC_MESSAGES/awf-$$gtk.mo
> +        done
> +    done
> +
> +    rm -rf icons-gtk*/ locale-gtk*/

this is just to delete the temporary directories created in the loop
