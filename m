From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fde-tools
Date: Mon, 11 Nov 2024 10:25:52 +0000
Message-ID: <355036.c2467796327@nixpkgs.nixlore.dev>
In-Reply-To: <355036@nixpkgs.nixlore.dev>
References: <355036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355036#issuecomment-2467796327
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a start that build, noit sure what to do with it tho
```nix
{
  stdenv,
  fetchFromGitHub,
  libfido2,
  json_c,
  cryptsetup,
  gitMinimal
}:

stdenv.mkDerivation (finalAttrs: {
  name = "fde-tools";
  version = "0.7.2";

  src = fetchFromGitHub {
    owner = "openSUSE";
    repo = "fde-tools";
    rev = "refs/tags/${finalAttrs.version}";
    hash = "sha256-WPstx6f9fzBJIBg8CIpP3zl9tzCJ564A82PsPlUtdv8=";
  };

  postPatch = ''
    # man page generator dont work at all 
    substituteInPlace Makefile \
      --replace-fail "SUBDIRS := man bash-completion" "SUBDIRS := bash-completion"
  '';

  makeFlags = [
    "DESTDIR=${placeholder "out"}"
  ];

  nativeBuildInputs = [
    libfido2
    json_c
    cryptsetup
    gitMinimal
  ];

  meta = {
    description = "Tools for controlling full disk encryption";
  };
})
```
