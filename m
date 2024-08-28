From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: update vulnerability description
Date: Wed, 28 Aug 2024 20:25:14 +0000
Message-ID: <338006.rc1735249395@nixpkgs.nixlore.dev>
In-Reply-To: <338006.patch.537d3c4b5a34@nixpkgs.nixlore.dev>
References: <338006@nixpkgs.nixlore.dev> <338006.patch.537d3c4b5a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338006#discussion_r1735249395
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
> @@ -34,11 +34,21 @@ stdenv.mkDerivation rec {
> [...]
> +      that an attack over the network is feasible. It is possible that a local
> +      attack might work – but if the attacker has local access to your device,
> +      upstream considers you to already be compromised.
> +
> +      Upstream is encouraging clients to migrate away from libolm to vodozemac,
> +      and have stated that libolm should not be used going forwards and that
> +      there are no plans to move to a another cryptography implementation or
> +      otherwise further maintain libolm at all.

I think that if we make a change here at all it should just be:

```suggestion
      It is not known that the issues can be exploited over the network in
      practical conditions. Upstream does not believe such an attack is
      feasible, but has stated that the library should not be used going
      forward, and there are no plans to move to a another cryptography
      implementation or otherwise further maintain the library at all.
```

and letting the links below stand for themselves rather than getting too into the weeds about one party’s statement on the matter.
