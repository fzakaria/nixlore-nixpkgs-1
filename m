From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-allauth: 0.61.1 -> 0.63.0
Date: Fri, 26 Apr 2024 11:40:24 +0000
Message-ID: <306556.c2079220499@nixpkgs.nixlore.dev>
In-Reply-To: <306556@nixpkgs.nixlore.dev>
References: <306556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306556#issuecomment-2079220499
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Looks like dj-rest-auth [erroneously imports from `allauth.socialaccount.providers.facebook.views` instead of `allauth.socialaccount.providers.facebook.providers`](https://github.com/iMerica/dj-rest-auth/blob/8f83b41511eacb0046401989cfa292395f1a76be/dj_rest_auth/tests/test_serializers.py#L3). This import worked incidentally, until [some stuff got moved around](https://github.com/pennersr/django-allauth/commit/a0d2db63ecf073710ba7d4c5fcdfee9a7809f0fd) just prior to django-allauth bumping its version to `0.62.0`

The `requirements.pip` for dj-rest-auth's tests [does specify django-allauth's version as `==0.61.1`](https://github.com/iMerica/dj-rest-auth/blob/8f83b41511eacb0046401989cfa292395f1a76be/dj_rest_auth/tests/requirements.pip#L2), so I suppose we should just wait until they bump the version to `0.62.x`.
