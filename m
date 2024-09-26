From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Thu, 26 Sep 2024 19:22:32 +0000
Message-ID: <343204.c2377755122@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2377755122
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the people are affected by the same issue using the latest versions:
https://forums.linuxmint.com/viewtopic.php?t=430314

Execution snippet from the latest version of this PR:
```
2024-09-26T19:10:35.381593 | proton.vpn.connection.persistence:94 | ERROR | CONN.PERSISTENCE:LOAD | Unexpected error parsing connection persistence file: /home/username/.cache/Proton/VPN/connection/connection_persistence.json
Traceback (most recent call last):
  File "/nix/store/zxac07q8binpzk82fq7lfydjc4zykpm5-python3.12-proton-vpn-api-core-0.33.12/lib/python3.12/site-packages/proton/vpn/connection/persistence.py", line 92, in load
    return ConnectionParameters.from_dict(file_content)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zxac07q8binpzk82fq7lfydjc4zykpm5-python3.12-proton-vpn-api-core-0.33.12/lib/python3.12/site-packages/proton/vpn/connection/persistence.py", line 53, in from_dict
    server=VPNServer.from_dict(data["server"])
                               ~~~~^^^^^^^^^^
KeyError: 'server'
```

This seems like an upstream issue. Also, it seems that their Github bug tracker cannot be used to raise issues.
