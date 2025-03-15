From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 15 Mar 2025 17:46:38 +0000
Message-ID: <388463.r2688003377@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#pullrequestreview-2688003377
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my god, GitHub just deleted the long text and code again I spent at least half an hour writing in the comment box here without warning because I probably dared accidentally navigate to another page or something. I can't wait until I no longer have to use this burning trash heap of a site whose downfall I pray for every single waking second of my life.

To keep it short this time, this would be great to have but does not model the config format correctly as it is right now.

Your current way of handling sections is ambiguous at the very least because of unnamed (!!) sections, which can occur anywhere; my suggestion would be to flatten them into one attrset, try parsing the attr name by splitting on the first space, and allow them to occur in a list so you can have multiple of the same unnamed section which are each a distinct scope.

```nix
let
  sectionType = submodule ({name, ...}: {
    options = {
      section.type = mkOption {
        type = str;
      };
      section.name = mkOption {
        type = str;
        default = "";
      };
    };
    config = {
      # parse 'name' if possible
      section.type = ...; 
      section.name = ...;
    };
    freeformType = settingsType;
  });
  atom = oneOf [int str bool sectionType]; # or whatever
  settingsType = either atom (listOf atom);
in {
  settings = {
    type = attrsOf settingsType;
  };
}
```

Then you can write this, similar to what nginx's vhosts where you can override the automatically chosen domain name.

```nix
{
  settings = {
    "service auth" = {
      # parsed as section = { type = "service"; name = "auth"; }
      
      vsz_limit = "512M";
    };
    "service" = [
      {
        # parsed as section = { type = "service"; name = ""; }
        
        type = "imap";
      }
      {...}
      ...
    ];
    "imapService" = {
      # or explicitly named
      section.type = "service";
      section.name = "imap";
      
      vsz_limit = "512M";
    };
  };
}
```

which you can then format to

```
service auth {
  vsz_limit = 512M
}
service {
  type = imap
}
service {
  ...
}
service imap {
  vsz_limit = 512M
}
```

You also have to sort the new version key in front for 2.4. Pretty sure the rest of the overall format is the same so this can be reused.

See https://doc.dovecot.org/2.3/configuration_manual/config_file/
