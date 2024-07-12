From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 05:18:52 +0000
Message-ID: <326406.c2224686984@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2224686984
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~After the change to using `buildCommand`, propagated build inputs stopped propagating. I added `recordPropagatedDependencies` manually to restore them.~~

I switched the derivations with hooks and propagated inputs back to using `installPhase`. I also dropped libcharset because that dylib is provided by libiconv.
