From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns-admin: fix build
Date: Tue, 07 Nov 2023 10:35:21 +0000
Message-ID: <264232.rc1384713052@nixpkgs.nixlore.dev>
In-Reply-To: <264232.patch.e73f3d007e45@nixpkgs.nixlore.dev>
References: <264232@nixpkgs.nixlore.dev> <264232.patch.e73f3d007e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264232#discussion_r1384713052
X-GitHub-Login: SuperSandro2000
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

Do they really not support pytest?
