From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Wed, 23 Apr 2025 12:57:24 +0000
Message-ID: <394444.c2824214642@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2824214642
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Again [the same failure](https://logs.ofborg.org/?key=nixos/nixpkgs.394444&attempt_id=0c90460c-93e9-4449-b330-bf9a2f335fbe) of the long llvm build due to low timeout:

Timeouts happen. The timeout on ofborg is quite low due to computation power being limited.
Hydra apparently has a timeout of 12h. I wouldn't worry too much about the CI timing out here, if the package itself does actually build locally. Once we get past 25.05 branchoff, we'll validate the package (and some basic core dependencies to get a minimal system) do build.

Or, also proposed, run this against a dedicated hydra job set, though that would have to wait a little later as hydra compute is basically booked until 25.05 release.
