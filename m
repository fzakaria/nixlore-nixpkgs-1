From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Tue, 02 Jul 2024 07:00:05 +0000
Message-ID: <320502.c2202104886@nixpkgs.nixlore.dev>
In-Reply-To: <320502@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#issuecomment-2202104886
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add:

> strictDeps = true;

(This is useful in separating kinds of dependencies for cross build. This should be `true` by default but for legacy reasons it is not)

Then, you can check if `python3` (maybe `bzip2`?) are only needed during build time, hence `nativeBuildInputs`. Otherwise if needed for final output it's `buildInputs`.
Also, check if application work as expected. (To confirm these dependencies are not needed at runtime.)
