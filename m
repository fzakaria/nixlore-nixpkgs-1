From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Sun, 03 Mar 2024 17:52:08 +0000
Message-ID: <278126.c1975243892@nixpkgs.nixlore.dev>
In-Reply-To: <278126@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#issuecomment-1975243892
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan https://github.com/NixOS/nixpkgs/pull/293058

If others could test it, please do. I have only tested that the server starts without error. I do not know if it is actually functional right now.

Import the module and enable the module in your NixOS config like so:
```nix
programs = {
  wivrn = {
    enable = true;
    package = pkgs.callPackage ../../pkgs/wivrn { }; # Will probably need to change this depending on your configuration structure.
    openFirewall = true;
    highPriority = true;
    defaultRuntime = true;
  };
};
```
