From: "Rconybea" <Rconybea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sphinxcontrib-ditaa: init at 1.0.2
Date: Tue, 07 May 2024 04:00:28 +0000
Message-ID: <309426.rc1591782542@nixpkgs.nixlore.dev>
In-Reply-To: <309426.rc1590575869@nixpkgs.nixlore.dev>
References: <309426@nixpkgs.nixlore.dev> <309426.rc1590575869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309426#discussion_r1591782542
X-GitHub-Login: Rconybea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [ sphinx ditaa ];
> +
> +  # no tests provided
> +  doCheck = false;
> +
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  unittestFlagsArray = [ "-s" "tests" ];

I've tried this -- it doesn't work out-of-the-box.   For sphinxcontrib-ditaa, get error like this:
```
AttributeError: module 'docutils.parsers.rst.directives' has no attribute 'images'
error: builder for '/nix/store/wkaisx7mz0l2a9yqlcisamp4g1rdfdaj-python3.11-sphinxcontrib-ditaa-1.0.2.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/ja2lng4abns53sxa2x9hdhnrqpjr0k78-python3.11-sphinxcontrib-ditaa-1.0.2/lib/python3.11/site-packages/sphinxcontrib/ditaa.py", line 45, in <module>
       >     class DitaaDirective(directives.images.Image):
       >                          ^^^^^^^^^^^^^^^^^
       > AttributeError: module 'docutils.parsers.rst.directives' has no attribute 'images'
```
I can see images.py in nix store path for python3.11-docutils-0.21.1,  but adding it as dependency isn't enough to make it available to pythonImportsCheck.

I also reviewed all the other sphinxcontrib-xxx default.nix files.    Of those,   there are about a dozen that don't supply pythonImportsCheck:

xxx in blockdiag, httpdomain, plantuml:   pass,  will submit separate PRs to add pythonImportsCheck.
xxx in apidoc, applehelp, devhelp, htmlhelp, websupport, newsfeed, qthelp, jsmath, serializinghtml:  fail,  sometimes similar symptoms to sphinxcontrib-ditaa;  sometimes a problem with circular references.
