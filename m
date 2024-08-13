From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Tue, 13 Aug 2024 23:28:29 +0000
Message-ID: <333236.rc1716093271@nixpkgs.nixlore.dev>
In-Reply-To: <333236.patch.244229a8b6f2@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev> <333236.patch.244229a8b6f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#discussion_r1716093271
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
> @@ -18,6 +18,29 @@ lib.recurseIntoAttrs {
> [...]
> +      script = ''
> +        mkdir $out
> +        touch $out/empty
> +        echo aaaaaaaaaaicjnrkeflncmrlk > $out/keymash
> +      '';
> +      hash = "sha256-eMy+6bkG+KS75u7Zt4PM3APhtdVd60NxmBRN5GKJrHs=";
> +    };
> +  };

These tests are now expected to fail if run on a machine without access to the internet, correct?
