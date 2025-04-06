From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sonar: init at 1.3.0
Date: Sun, 06 Apr 2025 00:22:40 +0000
Message-ID: <396265.rc2029999900@nixpkgs.nixlore.dev>
In-Reply-To: <396265.patch.5d21053e35b8@nixpkgs.nixlore.dev>
References: <396265@nixpkgs.nixlore.dev> <396265.patch.5d21053e35b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396265#discussion_r2029999900
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-sonar/package.nix b/pkgs/by-name/ca/cargo-sonar/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-KLw6kAR2pF5RFhRDfsL093K+jk3oiSHLZ2CQvrBuhWY=";
> +
> +  meta = {
> +    description = "Utility to produce some Sonar-compatible format from different Rust tools like cargo-clippy cargo-audit or cargo-outdated";
> +    mainProgram = "cargo-sonar";
> +    homepage = "https://gitlab.com/woshilapin/cargo-sonar";
> +    license = with lib.licenses; [

I reallllly dislike the look of license like this spread across multiple lines.
```
license = lib.licenses.mit;
```
would just look so much better. 

I also hold the same opinion for single maintainers like
```
maintainers = [ lib.maintainers.jonboh ];
```
but both ways are used frequently across nixpkgs
