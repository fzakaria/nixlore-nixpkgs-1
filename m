From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.uv: patch find_uv_bin()
Date: Wed, 05 Mar 2025 11:10:38 +0000
Message-ID: <387153.c2700604836@nixpkgs.nixlore.dev>
In-Reply-To: <387153@nixpkgs.nixlore.dev>
References: <387153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387153#issuecomment-2700604836
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > why not simply using `substituteInPlace` to, for instance, return the path early in the function body?
> 
> I thought this is cleaner. Initially I was going for a patch but that adds more lines to Nixpkgs. I could do
> 
> ```
> substituteInPlace python/uv/_find_uv.py
>   --replace-fail '"""Return the uv binary path."""' "return '$out/bin/uv'"
> ```
> 
> if you prefer.

Yes, maybe this is shorter at least...
No strong opinion though.
