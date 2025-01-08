From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 08 Jan 2025 22:13:24 +0000
Message-ID: <372170.rc1907923693@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1907815117@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1907815117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1907923693
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # Also import systemd logic into sub-services
> +    # extends the portable `services` option
> +    services = mkOption {
> +      type = types.attrsOf (
> +        types.submoduleWith {
> +          class = "service";
> +          modules = [
> +            ./service.nix

Correct. This constructs a self-referential type - see `visible = "shallow";` which makes that practical. It makes arbitrarily nested services possible. "Infinite types" are ok in the module system, with no noteworthy disadvantages.

In practice, 4 is already very deep, I think, but we don't need to enforce anything here.
