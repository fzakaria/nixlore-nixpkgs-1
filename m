From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] deemix: init at 4.3.0
Date: Wed, 29 Jan 2025 14:02:57 +0000
Message-ID: <377354.rc1933939359@nixpkgs.nixlore.dev>
In-Reply-To: <377354@nixpkgs.nixlore.dev>
References: <377354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377354#discussion_r1933939359
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deemix/package.nix b/pkgs/by-name/de/deemix/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    rm -r $(find -type d -name .turbo)
> +    cp -r builder/* $out/
> +    cat <<EOF > $out/bin/deemix
> +    #!${runtimeShell}
> +    exec ${nodejs}/bin/node $out/webui/dist/main.js
> +    EOF
> +    chmod +x $out/bin/deemix
> +  '';

runHook {pre,post}Install?
