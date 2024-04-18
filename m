From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: fix --self-contained builds
Date: Thu, 18 Apr 2024 11:45:38 +0000
Message-ID: <304780.c2063671949@nixpkgs.nixlore.dev>
In-Reply-To: <304780@nixpkgs.nixlore.dev>
References: <304780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304780#issuecomment-2063671949
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dealt with the `auto-patchelf: 4 dependencies could not be satisfied` errors by removing `autoPatchelfHook` from the packages.  I suspect it was meant to solve the same problem, but since only `singlefilehost` and not `apphost` had the dependencies injected, it wasn't actually adding anything to RPATH.
