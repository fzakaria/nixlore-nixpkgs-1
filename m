From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 22 Apr 2025 10:12:20 +0000
Message-ID: <374771.c2820844470@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2820844470
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pardon my ignorance, but how do I install it?
> 
> Because adding `lact` to `environment.systemPackages`, I assume it will install the outdated version 0.6.

@MerkuR-92  I did that like this:
```
  environment.systemPackages = with pkgs; [
    # ...
    (callPackage ./lact.nix { })
    # ...
];
```
while `lact.nix` is the file containing the derivation in the same folder.
be sure to `git add ` the file when running from a git repo or you'll get a file not found error.

/edit 

you need to add the systemd configuration since this is not included, iirc.
```
  systemd.services.lactd = {
    description = "AMDGPU Control Daemon";
    enable = true;
    serviceConfig = {
      # this path because we don't use pkgs.lact
      ExecStart = "/run/current-system/sw/bin/lact daemon";
    };
    wantedBy = [ "multi-user.target" ];
  };
```
'works on my machine' :sweat_smile:
I had to remove the 9070xt tests since I am on stable and hwinfo is too old.
https://github.com/andi242/nix/blob/main/modules/system/pc/default.nix
