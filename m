From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prosody fails to execute in staging-next, lua modules.
Date: Mon, 11 Mar 2024 15:55:55 +0000
Message-ID: <295025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295025
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

On staging-next prosody does not start.

```
Mar 11 04:30:54 node2 prosody-pre-start[1700]: **************************
Mar 11 04:30:54 node2 prosody-pre-start[1700]: Prosody was unable to find luasocket
Mar 11 04:30:54 node2 prosody-pre-start[1700]: This package can be obtained in the following ways:
Mar 11 04:30:54 node2 prosody-pre-start[1700]:   Debian/Ubuntu | sudo apt install lua-socket
Mar 11 04:30:54 node2 prosody-pre-start[1700]:        luarocks | luarocks install luasocket
Mar 11 04:30:54 node2 prosody-pre-start[1700]:          Source | http://www.tecgraf.puc-rio.br/~diego/professional/luasocket/
Mar 11 04:30:54 node2 prosody-pre-start[1700]: luasocket is required for Prosody to run, so we will now exit.
Mar 11 04:30:54 node2 prosody-pre-start[1700]: More help can be found on our website, at https://prosody.im/doc/depends
Mar 11 04:30:54 node2 prosody-pre-start[1700]: **************************
Mar 11 04:30:55 node2 prosody-pre-start[1700]: **************************
Mar 11 04:30:55 node2 prosody-pre-start[1700]: Prosody was unable to find LuaSec
Mar 11 04:30:55 node2 prosody-pre-start[1700]: This package can be obtained in the following ways:
Mar 11 04:30:55 node2 prosody-pre-start[1700]:   Debian/Ubuntu | sudo apt install lua-sec
Mar 11 04:30:55 node2 prosody-pre-start[1700]:        luarocks | luarocks install luasec
Mar 11 04:30:55 node2 prosody-pre-start[1700]:          Source | https://github.com/brunoos/luasec
Mar 11 04:30:55 node2 prosody-pre-start[1700]: LuaSec is required for Prosody to run, so we will now exit.
Mar 11 04:30:55 node2 prosody-pre-start[1700]: More help can be found on our website, at https://prosody.im/doc/depends
Mar 11 04:30:55 node2 prosody-pre-start[1700]: **************************
Mar 11 04:30:56 node2 systemd[1]: prosody.service: Control process exited, code=exited, status=1/FAILURE

```

Tried to override with the following yet no luck.

```
  services.prosody.package = pkgs.prosody.override {                                                                                                                                                                                         
    withExtraLuaPackages = p: with p; [luasocket luasec];                                                                                                                                                                                    
  };  
```

ping @teto 

thnx,
evrim.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295025
