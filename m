From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Tue, 29 Apr 2025 19:04:24 +0000
Message-ID: <394838.c2839927030@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-2839927030
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's for applications, where the documented pattern (passing `python3Packages` as parameter, then using `with python3Packages;`) is still perfectly valid. It's just that modules in `python-modules` must be generic over the accepted Python version and dependency versions.

But if you use `pythonPackages.callPackage` you get the stuff from pythonPackages as parameters, so you shouldn't use python3Packages or python312Packages or any of the other sets - it could lead to hard to debug issues.
