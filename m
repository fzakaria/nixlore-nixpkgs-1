From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 05:27:03 +0000
Message-ID: <265783.rc1398326283@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738544963@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738544963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398326283
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,304 @@
> [...]
> +      description = lib.mdDoc "User to run the program.";
> +      default = "bwdc";
> +    };
> +
> +    directory = mkOption {
> +      type = types.path;
> +      description = lib.mdDoc "Folder to store the config file.";
> +      default = "/etc/bitwarden/bwdc";

Is this really a good default?

As I understand it, this directory is essentially a temporary work directory, with no permanent state storage or static config, so it's hardly suitable for `/etc`. I feel like the default location should be be in `/tmp`, or even `/run` (so it stays in RAM instead of on disk, increasing the security of the secrets).

Can you comment a little more about what all actually goes in this directory, its lifetime, and sensitivity? It's hard to set up a test environment for this so I can actually watch what it does.

(Also, the description seems a little inaccurate to what this directory is actually used for.)
