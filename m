From: "serpent213" <serpent213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Mon, 22 Jan 2024 13:36:55 +0000
Message-ID: <280767.c1904021867@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-1904021867
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan

 dream2nix does not seem to work for me, there's basically no documentation and the community/devs are not able or willing to help on the Matrix chat or [GitHub issues](https://github.com/nix-community/dream2nix/issues/618). I made [an attempt](https://gist.github.com/serpent213/763d48bb453528aaf2e7568296643f78), but I suspect I'm pretty much on a wrong path there.

I had more success with buildNpmPackage and then using your systemd.tmpfiles hack to inject that into node-red. But I couldn't figure out so far how to bundle more than one package this way. (Which appears to be easier with dream2nix.) Adding it to the node-red overlay with `buildInputs = oldAttrs.buildInputs or [] ++ [ node-red-contrib-home-assistant-websocket ];` did not make any difference – which makes sense, since it's required during runtime. That's where your [earlier suggestion](#issuecomment-1890911150) would fit in, I assume.

Package example using buildNpmPackage
```nix
{ lib, buildNpmPackage, fetchFromGitHub }:

buildNpmPackage rec {
  pname = "node-red-contrib-home-assistant-websocket";
  version = "0.59.0";

  src = fetchFromGitHub {
    owner = "zachowj";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-BvptqazEfcRm5sdQrWNX46AfhLhPwAHC05fCHEOp9Xk=";
  };

  npmDepsHash = "sha256-ShWmaBrZWruDiILaH2AGxtcuP2F9Sw8LXnHW31lnJVk=";

  # The prepack script runs the build script, which we'd rather do in the build phase.
  npmPackFlags = [ "--ignore-scripts" ];

  meta = with lib; {
    description = "Node-RED integration with Home Assistant";
    license = licenses.mit;
  };
}
```
In your example it appears you created a separate flake (and repo) that also contains the node package sources. What I'm after is a way to pull in a number of packages via GitHub (or npm) from my main NixOS configuration.

Would be great if you could shed some more light, this is slightly frustrating...
