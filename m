From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Mon, 04 Mar 2024 02:28:30 +0000
Message-ID: <293135.c1975543672@nixpkgs.nixlore.dev>
In-Reply-To: <293135@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#issuecomment-1975543672
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t have much opinion (yet) for the best route. However some things you can look at: `toPythonModule` can be used to correctly expose in `pythonPackages`—look at e.g. or-tools aka ortools, among others, as an example (and precedent). It’s also possible to explicitly add the hooks e.g. `nativeBuildInputs = [ pythonPackages.pythonImportsCheckHook ]`—all(?) the hooks are in `pkgs/development/interpreters/python/hooks`.
