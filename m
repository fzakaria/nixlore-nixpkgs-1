From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bump binwalk to v3
Date: Sun, 27 Oct 2024 12:12:07 +0000
Message-ID: <350300.c2439990117@nixpkgs.nixlore.dev>
In-Reply-To: <350300@nixpkgs.nixlore.dev>
References: <350300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350300#issuecomment-2439990117
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felbinger  I've come up with the same solution basically
 I've just seen now that you've changed the previous message 

```nix
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  versionCheckHook,
  pkg-config,
  fontconfig,
}:

rustPlatform.buildRustPackage rec {
  pname = "binwalk-v3";
  version = "5ef95bf9b40409a8ea6a9b0c85f52b249a3ef861";

  src = fetchFromGitHub {
    owner = "ReFirmLabs";
    repo = "binwalk";
    rev = "${version}";
    sha256 = "sha256-XBFo0g4ZJZBWdEr7LwjEq3KHz1wceOCvBE5pt8V+fBg=";
  };

  cargoHash = "sha256-3DCwnthZEF7DAo5unhQ9WlHcToGUtJDfJrVPxvvmxWc=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ fontconfig ];

  # skip broken tests
  checkFlags = [
    "--skip=binwalk::Binwalk"
    "--skip=binwalk::Binwalk::analyze"
    "--skip=binwalk::Binwalk::extract"
    "--skip=binwalk::Binwalk::scan"
  ];

  passthru.tests.can-print-version = [ versionCheckHook ];

  meta = {
    description = "Firmware Analysis Tool";
    homepage = "https://github.com/ReFirmLabs/binwalk";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ alexandru0-dev ];
  };
}
```
