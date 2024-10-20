From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sun, 20 Oct 2024 12:59:41 +0000
Message-ID: <349360.c2424949815@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2424949815
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've thought of an interesting alternative to what's being done currently in this PR.

Instead of having two derivations, the FOD and the one constructed from the FOD, we would only have the FOD.
The construction of the actual vendor dir would then be moved to be handled by `cargoSetupHook` (it would just call the util script with the `create-vendor` subcommand)

This might be a better solution, though I haven't decided on it yet.
