From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Tue, 01 Apr 2025 13:11:57 +0000
Message-ID: <392018.rc2022828652@nixpkgs.nixlore.dev>
In-Reply-To: <392018.rc2022795473@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.rc2022795473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2022828652
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,331 @@
> [...]
> +  };
> +
> +  config = lib.mkIf (enabledInstances != { }) {
> +    assertions = [
> +      {
> +        # there is currently no special handling for "", and that results in funky socket names like `anubis-.sock`
> +        assertion = lib.all (name: name != "") (lib.attrNames enabledInstances);
> +        message = "All Anubis instances must have a non-empty name, for example `default`.";

there are instances in nixos where `""` does have special handling (e.g. redis). i guess we could also do that in this module as well.
