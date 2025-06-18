From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Wed, 18 Jun 2025 20:12:58 +0000
Message-ID: <417247.c2985563987@nixpkgs.nixlore.dev>
In-Reply-To: <417247@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#issuecomment-2985563987
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could reduce the change to (pseudo code): 
```
If notFound[I].contains("=")
{
 if notFound[I].contains(module)
      Remove from notFound
}
else if notFound[I] = module
... Like before
```
Maybe for this to work we need to also include the lines that start with the arrow (=>) and not just with dep, like this PR does. 
This way the check is weaker, but only for aliased plugins.
