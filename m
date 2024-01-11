From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Scrutiny
Date: Thu, 11 Jan 2024 00:06:32 +0000
Message-ID: <278588.c1885957765@nixpkgs.nixlore.dev>
In-Reply-To: <278588@nixpkgs.nixlore.dev>
References: <278588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278588#issuecomment-1885957765
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Low effort package successfully built (using nix-init):
```nix
{ lib
, buildGoModule
, fetchFromGitHub
}:

let
  version = "0.7.2";
in buildGoModule {
  inherit version;
  pname = "scrutiny";

  src = fetchFromGitHub {
    owner = "AnalogJ";
    repo = "scrutiny";
    rev = "v${version}";
    hash = "sha256-UYKi+WTsasUaE6irzMAHr66k7wXyec8FXc8AWjEk0qs=";
  };

  vendorHash = "sha256-SiQw6pq0Fyy8Ia39S/Vgp9Mlfog2drtVn43g+GXiQuI=";

  ldflags = [ "-s" "-w" ];

  doCheck = false;

  meta = with lib; {
    description = "Hard Drive S.M.A.R.T Monitoring, Historical Trends & Real World Failure Thresholds";
    homepage = "https://github.com/AnalogJ/scrutiny";
    license = licenses.mit;
    maintainers = with maintainers; [ ppom ];
    mainProgram = "scrutiny";
  };
}
```
I'd like to have it in nixpkgs as well, but I won't take the time to do this until [idk]
