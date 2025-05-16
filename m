From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: allow the use of a token file
Date: Fri, 16 May 2025 07:10:45 +0000
Message-ID: <392769.c2885848685@nixpkgs.nixlore.dev>
In-Reply-To: <392769@nixpkgs.nixlore.dev>
References: <392769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392769#issuecomment-2885848685
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any `readFile` from outside the flake inputs will be considered impure. 

Most nix secret management tools like sops-nix store encrypted files in the repo and store, and make the decrypted plaintext versions available in `/run/secrets` with proper permissions at nixos/home-manager profile activation time. Some other secret management tools store encrypted files the git repo, and decrypt them during repo checkout making the secrets readable at evaluation time. The strength and weakness with the latter approach is that any secret read and used at eval time _will_ be written to at least the `.drv` files in the store and become world-readable.

As such, using `readFile` will not achieve your goal of hiding this token from other users on the machine. You may consider trying to punch a hole in the `fetchurl` sandbox to read the file at build time.
