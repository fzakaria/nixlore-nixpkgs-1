From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spooftooph: init at 0.5.2
Date: Sun, 18 Feb 2024 14:27:51 +0000
Message-ID: <287874.c1951342004@nixpkgs.nixlore.dev>
In-Reply-To: <287874@nixpkgs.nixlore.dev>
References: <287874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287874#issuecomment-1951342004
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-n-n-a-l-e-e in this case, why the darwin check is skipped? Its output is:
> 
> ```
> Cannot nix-instantiate `spooftooph.passthru.tests' because:
> error: attribute 'tests' in selection path 'spooftooph.passthru.tests' not found
> ```
> 
> Does it depend from the upstream? Is there a way to implement it for darwin?

because `meta.platforms =  platforms.linux;` so the build is skipped for non-linux. getting it to work for darwin would require some work, looks like it uses bluez which is also linux only.
