From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Mon, 02 Dec 2024 20:47:56 +0000
Message-ID: <356796.rc1866593061@nixpkgs.nixlore.dev>
In-Reply-To: <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1866593061
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -42,22 +51,55 @@ in
> [...]
> +                  default = null;
> +                  description = "A path of a profile to include. Incompatible with profile.";
> +                  apply =
> +                    p:
> +                    assert (
> +                      lib.assertMsg (
> +                        (p != null && !options.profile.isDefined) || (p == null && options.profile.isDefined)
> +                      ) "`security.apparmor.policies.\"${name}\"` must define exactly one of either path or profile."

alternatively you could use the assertion mechanism of nixos https://nixos.org/manual/nixos/unstable/#sec-assertions
