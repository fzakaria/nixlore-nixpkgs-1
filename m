From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: eliminate exceptions
Date: Tue, 26 Dec 2023 04:53:59 +0000
Message-ID: <276800.c1869253416@nixpkgs.nixlore.dev>
In-Reply-To: <276800@nixpkgs.nixlore.dev>
References: <276800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276800#issuecomment-1869253416
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the outPaths have changed because the "unsupported" packages now have more `outputs`. Stuff like opencv4 and torch hasn't been affected, only the unsupported stuff has.

The solutions here are highly sub-optimal. There are upcoming refactors to the evalModules bit (incl. in Connor's cross-compilation PR) which might address this properly. It took some effort to satisfy Ofborg here without more global changes. 

Ofborg happy, and thanks to @aidalgol for the review. Merging this so we can start using `meta.unsupported`
