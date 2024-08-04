From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: add openssl dependency to libida64
Date: Sun, 04 Aug 2024 01:09:10 +0000
Message-ID: <331654.c2267225990@nixpkgs.nixlore.dev>
In-Reply-To: <331654@nixpkgs.nixlore.dev>
References: <331654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331654#issuecomment-2267225990
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out the problem. The manual section on `autoPatchelfHook` says

> You can also specify a runtimeDependencies variable which lists dependencies to be unconditionally added to rpath of all **executables**

(emphasis added). Since `libida64.so` is not an executable, `runtimeDependencies` are not added to it. However, this becomes a problem because it is the object that the `dlopen()` originates from.
