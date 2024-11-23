From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module feature request: `fonts.fontconfig.localConf` as attrset
Date: Sat, 23 Nov 2024 03:16:02 +0000
Message-ID: <358299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358299
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As a NixOS user, it would be good to be able to specify structured configuration like `fonts.fontconfig.localConf` as an attrset, rather than as raw XML.

Example of current configuration:
```nix
{
  fonts.fontconfig.localConf = ''
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
    <fontconfig>
      <alias binding="same">
        <family>Helvetica</family>
        <accept>
          <family>Liberation Sans</family>
        </accept>
      </alias>
      <alias binding="same">
        <family>Zapf Dingbats</family>
        <accept>
          <family>FreeSerif</family>
        </accept>
      </alias>
    </fontconfig>
  '';
};
```
Suggested alternative structure:
```nix
{
  fonts.fontconfig.aliases = {
    Helvetica = "Liberation Sans";
    "Zapf Dingbats" = "FreeSerif";
  };
};
```
I don't know enough of `man 5 fonts-conf` or `fonts.dtd` to see whether there are any major issues with this structure. For example, is the `binding` attribute set to something other than `same` often enough to warrant that being configurable as well? We probably wouldn't want to end up with something which is basically a mirror of the XML structure, like this (or possibly even more complex, depending on whether any of these values could be arrays):
```nix
{
  fonts.fontconfig.aliases = [
    {
      binding = "same";
      family = "Helvetica";
      accept.family = "Liberation Sans";
    }
    {
      binding = "same";
      family = "Zapf Dingbats";
      accept.family = "FreeSerif";
    }    
  ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358299
