From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyter-themes: init at 0.20.0
Date: Tue, 16 Sep 2025 17:07:11 +0000
Message-ID: <417866.c3299636245@nixpkgs.nixlore.dev>
In-Reply-To: <417866@nixpkgs.nixlore.dev>
References: <417866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417866#issuecomment-3299636245
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. It appears to be a case of https://github.com/NixOS/nixpkgs/issues/45503: `lesscpy` is a Python application currently built with `buildPythonApplication`, but the way it is used form `jupyter-themes` is by `import`ing the `lesscpy` module, i.e. it is used as a Python package, not as an applications. I guess the way to fix this is by converting `lesscpy` from `buildPythonApplication` to `buildPythonPackage`, so that the package is propagated into the Python environment of its dependents.

That said, I'm confused why this isn't caught by the `pythonImportsCheck = [ "jupyterthemes" ];` in jupyter-themes, as that (AFAIK) should do exactly the same test as you do?
