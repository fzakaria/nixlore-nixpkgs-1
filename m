From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unbound: settings attrset has too strict type
Date: Tue, 30 Dec 2025 02:43:45 +0000
Message-ID: <380734.c3698147507@nixpkgs.nixlore.dev>
In-Reply-To: <380734@nixpkgs.nixlore.dev>
References: <380734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380734#issuecomment-3698147507
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into the exact same issue, it is actually an error in your config.

The `rpz` block(s) must be declared **outside** of the `server` block.

You have:
```nix
  services.unbound = {
    enable = true;
    settings = {
      server = {
        module-config = "\"respip iterator\"";
        # rpz within server block
        rpz = {
          name = "rpz.delegacy.monostack.org";
          url = "https://codeberg.org/Mynacol/delegacy-rpz/raw/branch/experimental/rpz.delegacy.monostack.org.zone";
        };
      };
    };
  };
```
The corrected form would be: 
```nix
  services.unbound = {
    enable = true;
    settings = {
      server = {
        module-config = "\"respip iterator\"";
      };
      # rpz in its own block. You can also use a list to declare multiple rpz blocks for different blocklists
      rpz = {
        name = "rpz.delegacy.monostack.org";
        url = "https://codeberg.org/Mynacol/delegacy-rpz/raw/branch/experimental/rpz.delegacy.monostack.org.zone";
      };
    };
  };
```
Hope this helps, I was totally stuck on this as well!
