From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Mon, 25 Mar 2024 18:04:27 +0000
Message-ID: <298535.rc1538027675@nixpkgs.nixlore.dev>
In-Reply-To: <298535.rc1537695666@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev> <298535.rc1537695666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#discussion_r1538027675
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

If you read the CVE request, unsetting `HAVE_POPEN` was a workaround for the issue disabling the popen support completely. The actual solution would be to fix the underlining issue (that is having shell injection in filenames).

I didn't see the commit that fixed the issue (the CVE link goes to a dead link since upstream migrated its Git host), but since the CVE was closed I assume the code was fixed.
