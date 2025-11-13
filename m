From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Thu, 13 Nov 2025 19:44:49 +0000
Message-ID: <413335.rc2524721448@nixpkgs.nixlore.dev>
In-Reply-To: <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev> <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#discussion_r2524721448
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-agnocomplete/default.nix b/pkgs/development/python-modules/django-agnocomplete/default.nix

This should fix most of the broken tests:

```suggestion

  postPatch = ''
    # 1. The "default.html" templates for forms and formsets will be removed.
    #    These were proxies to the equivalent "table.html" templates, but the new
    #    "div.html" templates will be the default from Django 5.0.
    #    https://docs.djangoproject.com/en/4.2/releases/4.1/
    #    https://docs.djangoproject.com/en/4.2/ref/forms/api/#as-div
    #
    # 2. assertQuerysetEqual() is deprecated in favor of assertQuerySetEqual()
    substituteInPlace demo/tests/test_fields.py \
      --replace-fail '"{}".format(form)' 'form.as_div()' \
      --replace-fail "assertQuerysetEqual" "assertQuerySetEqual"
  '';

```
