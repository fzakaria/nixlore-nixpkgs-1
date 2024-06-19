From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Wed, 19 Jun 2024 16:27:31 +0000
Message-ID: <299309.c2179088043@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2179088043
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas
- On the error message:
  - Good catch! I readded the option and put an `internal = true;`
- On accepting `oidcIssuerPrivateKeyFile`:
  - I am quite against writing the file content directly into the YAML file: secrets should not be put into the nix store as it is readable by everyone
  - #319716 is the prerequisite to be able to set this secret securely from the module. From my understanding, the only secure workaround is to do something like what was said previously: [comment 1](https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2045898077), [comment 2](https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2108501250)

@hatch01
- Good catch, my bad. Fixed it, `nixos-rebuild` now works on my machine
