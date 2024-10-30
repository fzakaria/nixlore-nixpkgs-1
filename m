From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kontroll: 1.0.1 -> 1.0.3
Date: Wed, 30 Oct 2024 23:29:49 +0000
Message-ID: <348518.rc1823591908@nixpkgs.nixlore.dev>
In-Reply-To: <348518.rc1823225583@nixpkgs.nixlore.dev>
References: <348518@nixpkgs.nixlore.dev> <348518.rc1823225583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348518#discussion_r1823591908
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kontroll/package.nix b/pkgs/by-name/ko/kontroll/package.nix
> @@ -1,25 +1,47 @@
> [...]
> +
> +  # Needed for compiling the examples
> +  checkInputs = lib.optionals stdenv.isDarwin (
> +    with darwin.apple_sdk.frameworks;
> +    [
> +      Foundation
> +      AppKit
> +      Vision

It built with this one and refused to do so when it was not present, logging what exact framework was missing. Let me try again.
