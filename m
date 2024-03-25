From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Mon, 25 Mar 2024 14:33:08 +0000
Message-ID: <298535.rc1537695666@nixpkgs.nixlore.dev>
In-Reply-To: <298535.patch.dd65942c9a5a@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev> <298535.patch.dd65942c9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#discussion_r1537695666
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  outputs = [ "out" "man" ];
> +
> +  patches = [
> +    # CVE Request: GraphicsMagick and ImageMagick popen() shell vulnerability
> +    # via filename
> +    # https://web.archive.org/web/20160530051451/http://permalink.gmane.org/gmane.comp.security.oss.general/19669
> +    ./001-disable-popen.patch

Is this patch still necessary? From https://nvd.nist.gov/vuln/detail/CVE-2016-5118 this was fixed in version 1.3.24.
