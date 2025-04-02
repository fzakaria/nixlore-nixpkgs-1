From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libbytesize
Date: Wed, 02 Apr 2025 13:03:05 +0000
Message-ID: <384581.c2772499286@nixpkgs.nixlore.dev>
In-Reply-To: <384581@nixpkgs.nixlore.dev>
References: <384581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384581#issuecomment-2772499286
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested this with the Python requests package and confirmed that the .pyc files are created before the pythonImportsCheck phase, likely during the build phase.

That makes sense!

> Then, I added a step in the postInstall phase to compile the code during the build rather than later in the import phase, and this resolved the issue.

Nice! That sounds like a reasonable solution to me!

(I'm not sure why this package isn't built with the regular `buildPythonPackage`  infrastructure but that's probably not worth pulling on further, a 'workaround' of compiling in the `postInstall` phase sounds fine to me)
