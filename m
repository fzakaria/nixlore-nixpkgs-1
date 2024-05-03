From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauri-beta: init at 2.0.0-beta.17
Date: Fri, 03 May 2024 15:53:54 +0000
Message-ID: <308819.c2093285242@nixpkgs.nixlore.dev>
In-Reply-To: <308819@nixpkgs.nixlore.dev>
References: <308819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308819#issuecomment-2093285242
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here if you want to continue on to it but I am moving this to an overlay.

```nix
{ lib
, stdenv
, rustPlatform
, fetchFromGitHub
, openssl
, pkg-config
, glibc
, libsoup
, cairo
, gtk3
, webkitgtk
, darwin
}:

let
  inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
in
rustPlatform.buildRustPackage rec {
  pname = "tauri";
  version = "2.0.0-beta.17";

  src = fetchFromGitHub {
    owner = "tauri-apps";
    repo = "tauri";
    rev = "tauri-${version}";
    hash = "sha256-M+L8R4DIiWBVYFSBYc6rcsxEqJipDfK0R5KqSTldQjE";
  };

  # Manually specify the sourceRoot since this crate depends on other crates in the workspace. Relevant info at
  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
  sourceRoot = "${src.name}/tooling/cli";

  cargoHash = "sha256-45R8oyWwI1rgclhC7jehZQrDEPanJPqLSpg0v6TimQo=";

  nativeBuildInputs = [ 
	    pkg-config
	  ];
	
	  buildInputs = [ 
	    openssl
	  ] 
	  ++ lib.optionals stdenv.isLinux [ 
	    glibc libsoup cairo gtk3 webkitgtk 
	  ]
	  ++ lib.optionals stdenv.isDarwin [ 
	    CoreServices 
	    Security 
	    SystemConfiguration 
	  ];
	  
	  strictDeps = true;

  meta = {
	    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
	    homepage = "https://tauri.app/";
	    license = with lib.licenses; [ asl20 /* or */ mit ];
	    mainProgram = "cargo-tauri-beta";
	    maintainers = with lib.maintainers; [ dit7ya happysalada eveeifyeve ];
	  };
	}
```
