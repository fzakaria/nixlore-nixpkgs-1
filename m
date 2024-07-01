From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Mon, 01 Jul 2024 18:55:09 +0000
Message-ID: <318005.rc1661429351@nixpkgs.nixlore.dev>
In-Reply-To: <318005@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1661429351
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +    # "install -D" creates missing folders
> +    install -D filius.jar $JAR
> +    cp -r . $CUSTOM_LIBS/
> +
> +    makeWrapper ${jre}/bin/java $out/bin/filius \
> +      --add-flags "-Duser.dir=$CUSTOM_LIBS/" \
> +      --add-flags "-Xmx512M" \

is it recommended to specify the maximum amount of memory the application may use?
