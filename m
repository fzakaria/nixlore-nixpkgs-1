From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Sun, 02 Jun 2024 20:42:29 +0000
Message-ID: <316647.rc1623649704@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623412306@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623412306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1623649704
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      runHook postInstall
> +    '';
> +  };
> +in
> +stdenvNoCC.mkDerivation rec {
> +  inherit pname version;
> +
> +  buildInputs = [ protege-build ];

> It is, but I wanted to keep them separate according to the following reasoning:
> 
>     * the result of the Maven build contains a target-agnostic directory containing all the necessary jars plus a launcher script for every platform

How are you so sure that this `protege-build` is the same for all platforms?

> 
>     * what distinguishes an installation for a certain platform from one for another platform is just how the produced files are placed in the filesystem (e.g. where the icon files are copied)

I'm not sure you gain anything with this. Do you want to save a few kilobytes on Hydra? What's important, is that both platforms have the same `mvnHash`.

> So why not produce a perfectly agnostic build that is the same for all platforms, and then produce a platform-specific symlink structure that refers to its relevant components as part of a platform-specific derivation? This way, when Darwin systems will be supported by this package, both Linux and Darwin builds would share the same core derivation and access it via symlinks, organized according to their platform-specific filesystem conventions. This can save space and, potentially, computation,

Yes I agree with the computation argument, but I'm not sure it is worth the readabilty penalty, and the harder overriding capabilities.

> as a single multi-target derivation would need to be evaluated for every end platform and would duplicate perfectly agnostic Java bytecode for no reason.
> 
> I don't know if my explanation is clear...

You were clear, it's just that since the `java` compiler is different between the platforms, I suspect that the derivations won't get the same hash (which is based on their inputs).
