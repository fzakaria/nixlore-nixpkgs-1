From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsStatic.haskellPackages: run checks by default
Date: Sat, 21 Dec 2024 19:38:29 +0000
Message-ID: <342094.c2558217070@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094#issuecomment-2558217070
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure, yet, whether that's because hspec-discover is prefixed somehow or whether it's not passed as nativeBuildInput or ... I don't know.

It seems like the generic-builder doesn't support `propagatedNativeBuildInputs`, which I think we'd need here?

hspec has hspec-discover as `libraryHaskellDepends`, which is added to `propagatedBuildInputs`, which.. doesn't help us here.
