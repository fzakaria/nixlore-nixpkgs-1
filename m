From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edirect: init at 23.6.20250307
Date: Sat, 22 Mar 2025 18:19:17 +0000
Message-ID: <390723.rc2008831892@nixpkgs.nixlore.dev>
In-Reply-To: <390723.rc1999388580@nixpkgs.nixlore.dev>
References: <390723@nixpkgs.nixlore.dev> <390723.rc1999388580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390723#discussion_r2008831892
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edirect/package.nix b/pkgs/by-name/ed/edirect/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +          cat > $out/bin/$tool <<EOF
> +    #!/bin/sh
> +    exec $out/edirect/$tool.$mainPlatform "\$@"
> +    EOF
> +          chmod +x $out/bin/$tool
> +        done
> +        for file in eaddress eblast econtact edirect efetch egquery einfo elink epost esearch espell etimelines esummary; do
> +          if [ -f $file ]; then

I moved them to passthru.tests.basic section
