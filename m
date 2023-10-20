From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-health: init at 0.2.3
Date: Fri, 20 Oct 2023 15:18:50 +0000
Message-ID: <261683.c1772935802@nixpkgs.nixlore.dev>
In-Reply-To: <261683@nixpkgs.nixlore.dev>
References: <261683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261683#issuecomment-1772935802
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi I just pushed the updated commit, fixing it by switching to `darwin.apple_sdk_11_0.frameworks` and adding `CoreFoundation`.

nix-health uses the `sysinfo` crate which doesn't work with sdk_10. Ref,

- https://github.com/GuillaumeGomez/sysinfo/issues/915
- https://github.com/FuelLabs/fuel.nix/issues/64
- https://discourse.nixos.org/t/unable-to-link-to-corefoundation-symbols-even-though-corefoundation-framework-is-provided-as-buildinput-x86-64-darwin/28612
- [This might not be related] https://discourse.nixos.org/t/help-with-rust-linker-error-on-darwin-cfurlresourceisreachable/2657
