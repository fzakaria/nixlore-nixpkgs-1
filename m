From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-json-widget: init at 2.0.1
Date: Sat, 26 Oct 2024 14:18:57 +0000
Message-ID: <351419.rc1817859687@nixpkgs.nixlore.dev>
In-Reply-To: <351419.patch.bf95ef2b59c8@nixpkgs.nixlore.dev>
References: <351419@nixpkgs.nixlore.dev> <351419.patch.bf95ef2b59c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351419#discussion_r1817859687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-json-widget/default.nix b/pkgs/development/python-modules/django-json-widget/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    ${python.interpreter} runtests.py
> +
> +    runHook postCheck
> +  '';

Strong preference for running django tests through pytest.

```suggestion
  nativeCheckInputs = [
    pytest-django
    pytestCheckHook
  ];
  
  preCheck = ''
    export DJANGO_SETTINGS_MODULE=tests.settings
  '';
```
