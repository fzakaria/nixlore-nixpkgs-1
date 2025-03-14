From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Fri, 14 Mar 2025 03:29:28 +0000
Message-ID: <389204.c2723318893@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2723318893
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau: I agree it probably makes more sense to put the variables in hook.

After removing `setEnv` cross building helix broke because `cc-rs` wasn't able to figure out what compiler to use in a vendor dependency. Relevant environment variables are explained here: https://docs.rs/cc/latest/cc/

I suspect there is a long tail of dependencies like this where `build.rs` isn't perfect, so we need to set some of these more obscure variables to keep everything building.

Testing cross helix now.
