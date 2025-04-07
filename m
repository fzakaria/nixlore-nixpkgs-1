From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Mon, 07 Apr 2025 14:50:16 +0000
Message-ID: <395169.c2783612130@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2783612130
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Velnbur You are just overriding the wrong thing. It needs to be like this:
```
emacs29MacPort = (pkgs.emacs29-macport.overrideAttrs (o: {
  version = "29.4";
  src = pkgs.fetchgit {
    url = "https://bitbucket.org/mituharu/emacs-mac.git";
    rev = "7cc5e67629363d9e98f65e4e652f83bb4e0ee674";
    sha256 = "sha256-Uv0AX0d5JLgxHlBD70OIDOO/ImMA6hH1fs5hCuMxw7c=";
  };
  configureFlags = o.configureFlags ++ [
    "CFLAGS=-DMAC_OS_X_VERSION_MAX_ALLOWED=101201"
    "CFLAGS=-DMAC_OS_X_VERSION_MIN_REQUIRED=101201"
  ];
})).override {
    # jww (2025-04-02): https://github.com/NixOS/nixpkgs/issues/395169
    withNativeCompilation = false;
};
```
You see here how I have both `overrideAttrs` _and_ `override`. One is for overriding parameters in the definition of the derivation, the other is for overriding arguments passed to the expression.
