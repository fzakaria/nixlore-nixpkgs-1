From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: fix build
Date: Wed, 07 Feb 2024 00:36:04 +0000
Message-ID: <286828.c1931025408@nixpkgs.nixlore.dev>
In-Reply-To: <286828@nixpkgs.nixlore.dev>
References: <286828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286828#issuecomment-1931025408
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're fixing this again, we're going to have to mark it with `knownVulnerabilities` for CVE-2023-50943 and CVE-2023-50944.

I have a branch attempting to bump to 2.8.1 (https://github.com/risicle/nixpkgs/tree/ris-airflow-2.8.1) and have got it building but not quite working (after a lot of effort) because they've redesigned their packaging entirely in 2.8.x in a way that makes it tricky to include the core (necessary) providers in the same package. Their "intended" installation method has the airflow package _depend_ on these core provider packages... which must themselves either have an undeclared dependency on airflow or maybe only a build-time one, not sure, but suffice to say installation from anything other than their wheels hasn't really been considered. I didn't really progress past that because I realised the absurdity of trying to maintain such a complex package that I don't actually use, I have no real idea whether it _works_ properly or not.

Note when doing this work I found I had to also bump `swagger-ui-bundle`.

```
      # a knock-on effect from overriding the connexion version
      swagger-ui-bundle = pySuper.swagger-ui-bundle.overridePythonAttrs (o: rec {
        version = "0.0.9";
        src = fetchPypi {
          pname = "swagger_ui_bundle";
          version = version;
          hash = "sha256-tGKqFGAmF5areP1GY5Yaf280fOAXYPEwO7vfYw8R9RY=";
        };
        format = "setuptools";
        pyproject = null;
        postPatch = ''
          substituteInPlace setup.py --replace "setup_requires=['pytest-runner', 'flake8']" "setup_requires=[]"
        '';
        nativeBuildInputs = [];
      });
```

All that said, I'll review/approve with the `knownVulnerabilties` set.
