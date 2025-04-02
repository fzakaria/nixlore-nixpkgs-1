From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libbytesize
Date: Wed, 02 Apr 2025 12:51:44 +0000
Message-ID: <384581.c2772468341@nixpkgs.nixlore.dev>
In-Reply-To: <384581@nixpkgs.nixlore.dev>
References: <384581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384581#issuecomment-2772468341
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @raboof,

I tested this with the Python requests package and confirmed that the .pyc files are created before the pythonImportsCheck phase, likely during the build phase. Then, I added a step in the postInstall phase to compile the code during the build rather than later in the import phase, and this resolved the issue.

I believe the problem was due to pythonImportsCheck running at different times across builds, which caused the moddate in the .pyc files to change, making the build non-reproducible.
