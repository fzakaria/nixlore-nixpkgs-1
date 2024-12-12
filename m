From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama CLI Can Access Files But API Endpoint Cannot
Date: Thu, 12 Dec 2024 16:46:50 +0000
Message-ID: <364455.c2539476478@nixpkgs.nixlore.dev>
In-Reply-To: <364455@nixpkgs.nixlore.dev>
References: <364455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364455#issuecomment-2539476478
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely seems related to the PR. I see this line was added https://github.com/NixOS/nixpkgs/blob/a73246e2eef4c6ed172979932bc80e1404ba2d56/nixos/modules/services/misc/ollama.nix#L233
which likely the cause for this behavior. Not sure if we want to change this or not. 

I care less about `/tmp` and more about allowing ollama access to some user directories. But as of now, I can't even assign my current user to the service, since for my user `isNormalUser` is true and not `isSystemUser` as required by the service. So I believe the solution would be to create a new user with read permissions to access to my home directory. Though I can't seem to find a way to do this through my `configuration.nix`. Do you know?

Another solution may be allowing passing additional paths to https://github.com/NixOS/nixpkgs/blob/a73246e2eef4c6ed172979932bc80e1404ba2d56/nixos/modules/services/misc/ollama.nix#L211
