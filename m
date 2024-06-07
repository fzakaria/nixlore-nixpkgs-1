From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: mark as broken on darwin
Date: Fri, 07 Jun 2024 14:54:20 +0000
Message-ID: <312987.c2155010678@nixpkgs.nixlore.dev>
In-Reply-To: <312987@nixpkgs.nixlore.dev>
References: <312987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312987#issuecomment-2155010678
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not compatible with macOS 11
> 
> 
> 
> `stdenv.hostPlatform.darwinMinVersion` returns 11 on (I believe) pretty much all current darwin versions, even on my existing 14.4 macbook, resulting in this package not building on any mac that Im aware of. Is this intentional? Doesnt seem to match what the comment states about it being specific to macOS 11
> 
> 
> 
> cc @reckenrode on how these variables are defined/what they mean

`hostPlatform.darwinMinVersion` set the deployment target.

Did upstream drop support for macOS 11, or do they simply require a newer SDK (that is not yet available in nixpkgs)? It is possible to use or require a newer SDK and support older OS deployment using availability checks and other techniques.

The currently available SDKs in nixpkgs are 10.12 and 11.0. After the ld64 and Darwin cross stuff lands, I will be working on an SDK refactor that will make changing the SDK more robust and adding new ones easier. There is no ETA on that except for `by 24.11`.
