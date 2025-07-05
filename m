From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sat, 05 Jul 2025 03:24:11 +0000
Message-ID: <406638.rc2186495519@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2183206406@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2183206406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2186495519
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -41,6 +150,263 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +
> +  passthru = {
> +    efi = "boot/xen-${finalAttrs.upstreamVersion}.efi";
> +    flaskPolicy =
> +      if withFlask then
> +        warn "This Xen was compiled with FLASK support, but the FLASK file may not match the Xen version number. Please hardcode the path to the FLASK file instead." "boot/xenpolicy-${finalAttrs.upstreamVersion}"
> +      else
> +        throw "This Xen was compiled without FLASK support.";

Yeah I'm not sure I want to drop the flask stuff. If we build without checkpolicy, the flask stuff is still built, but it won't work.
This may be sort of janky but there's not much we can do here.
