From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Thu, 26 Oct 2023 19:56:29 +0000
Message-ID: <261266.c1781809699@nixpkgs.nixlore.dev>
In-Reply-To: <261266@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#issuecomment-1781809699
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One approach  could look like this:

```nix
{ lib
, python3
, withHetzner ? true
}:

let
  python = python3.override {
    packageOverrides = self: super: {
      octodns-hetzner = self.callPackage ./plugins/octodns-hetzner.nix { };
    };
  };
in
python.pkgs.buildPythonApplication {
  pname = "octodns";
  # ...  

  propagatedBuildInputs = with python.pkgs; [
    # ...
  ]
  ++ lib.optional withHetzner python.pkgs.octodns-hetzner;
}
