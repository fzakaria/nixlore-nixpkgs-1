From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typora: fix
Date: Thu, 05 Dec 2024 22:41:29 +0000
Message-ID: <362036.c2521628111@nixpkgs.nixlore.dev>
In-Reply-To: <362036@nixpkgs.nixlore.dev>
References: <362036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362036#issuecomment-2521628111
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@npulidomateo Thank you 

What do you think with this : 

```
launchScript = writeTextFile {
  name = "typora-launcher";
  executable = true;
  text = ''
    #!${stdenv.shell}
    
    # Configuration directory setup
    XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-~/.config}
    TYPORA_CONFIG_DIR="$XDG_CONFIG_HOME/Typora"
    TYPORA_DICT_DIR="$TYPORA_CONFIG_DIR/typora-dictionaries"
    
    # Remove existing read-only dictionary directory if it exists
    if [ -d "$TYPORA_DICT_DIR" ]; then
      rm -rf "$TYPORA_DICT_DIR"
    fi
    
    # Create config directories with proper permissions
    mkdir -p "$TYPORA_CONFIG_DIR"
    mkdir -p "$TYPORA_DICT_DIR"
    chmod 755 "$TYPORA_CONFIG_DIR"
    chmod 777 "$TYPORA_DICT_DIR"
    
    # Read user flags if they exist
    if [ -f "$XDG_CONFIG_HOME/typora-flags.conf" ]; then
      TYPORA_USER_FLAGS="$(sed 's/#.*//' "$XDG_CONFIG_HOME/typora-flags.conf" | tr '\n' ' ')"
    fi
    
    exec ${typoraFHS}/bin/typora-fhs "$@" $TYPORA_USER_FLAGS
  '';
};
```
