From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Wed, 10 Jul 2024 02:23:54 +0000
Message-ID: <262131.c2219362389@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-2219362389
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not super familiar with the binary format on MacOS but is this not just extracting debug symbols into a separate file from the looks of it? In that case you could also just try to disable the strip phase in stdenv. Usually debug symbols are just part of the binary. Release builds in rust might not have that until you introduce a release build with debug symbols in your Cargo.toml.
