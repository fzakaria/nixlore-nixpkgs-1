From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] openssh: Limit capabilities of the sshd service
Date: Fri, 18 Oct 2024 22:22:31 +0000
Message-ID: <348701.rc1807064898@nixpkgs.nixlore.dev>
In-Reply-To: <348701.rc1806585714@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev> <348701.rc1806585714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701#discussion_r1807064898
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -539,204 +789,306 @@ in
> [...]
> +                    -N ""
> +              fi
> +            '')}
> +          '';
> +
> +          serviceConfig =
> +            {
> +              CapabilityBoundingSet = [

1. This is a draft PR, please leave feedback until it is ready for review.
2. Because someone would complain if I put a bunch of them in the same commit.
3. Because reverting is infinitely easier if it's done one commit per capability
4. I'm not an expert on systemd or sshd, so I'm simply following the recommendations of `systemd-analyze security sshd`.
5. This is not "repeated history", it's one capability per commit, for ease of reverting.
6. Please explain what you mean by "capability groups". That term is so vague that I'm not going to go on a wild goose chase trying to guess at what you meant.
