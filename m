From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kontroll: 1.0.1 -> 1.0.3
Date: Thu, 31 Oct 2024 00:01:33 +0000
Message-ID: <348518.rc1823612329@nixpkgs.nixlore.dev>
In-Reply-To: <348518.rc1823225583@nixpkgs.nixlore.dev>
References: <348518@nixpkgs.nixlore.dev> <348518.rc1823225583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348518#discussion_r1823612329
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

Just tried, sharing output. Check the last 10 lines or so for the relevant failure info.

The one that fails is one of the examples, but this should be available as a Darwin framework anyways no?

```console
$ nix build .#kontroll -L
```

[nix-build-kontroll.log](https://github.com/user-attachments/files/17580224/nix-build-kontroll.log)
