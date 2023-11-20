From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns-admin: fix build
Date: Mon, 20 Nov 2023 14:31:11 +0000
Message-ID: <264232.rc1399287641@nixpkgs.nixlore.dev>
In-Reply-To: <264232.rc1384713052@nixpkgs.nixlore.dev>
References: <264232@nixpkgs.nixlore.dev> <264232.rc1384713052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264232#discussion_r1399287641
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-seasurf/default.nix b/pkgs/development/python-modules/flask-seasurf/default.nix
> @@ -12,6 +12,29 @@ buildPythonPackage rec {
> [...]
> +      --replace "client.set_cookie('www.example.com', self.csrf._csrf_name, token)" "client.set_cookie(self.csrf._csrf_name, token, domain='www.example.com')" \
> +      --replace "c.delete('/foo/baz'," "c.delete('/foo/baz', content_type='application/json'," \
> +
> +    # Headers need to specify a content type
> +    sed -i "s#\(post\|delete\)(\(u\?'[^']*'\(, headers=headers\)\?\))#\1(\2, content_type='application/json')#g" test_seasurf.py
> +
> +    # Disable some tests
> +    sed -i "s#\(\(test_header_set_on_post\|test_https_good_referer\|test_https_referer_check_disabled\)(self):\)#\1\n        return#g" test_seasurf.py

Sorry, didn’t have time in the last weeks to look at this again (not yet sure if I will find time in the coming weeks).

I tried `disabledTests` and it didn’t work (I don’t remember which test system this uses but I didn’t even find a command line flag to skip tests).
