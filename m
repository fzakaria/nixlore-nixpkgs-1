From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Fri, 16 May 2025 22:25:27 +0000
Message-ID: <401770.c2887781284@nixpkgs.nixlore.dev>
In-Reply-To: <401770@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#issuecomment-2887781284
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some research, I found out that the package is more broken that I thought because jcop backend of `malware_detection` in django-lasuite try to use the class variable `name` from django's `InMemoryFileNode`. But in the version of django 5 in nixpkgs, this class is broken because it do not call the `__init__` function of its super class. It has been fixed: https://github.com/django/django/pull/18453

Should we patch `django_5` for now?
