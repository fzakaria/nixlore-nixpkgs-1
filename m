From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage containers can't runt nix-friendly `#!/usr/bin/env bash` script
Date: Thu, 16 Jan 2025 11:51:32 +0000
Message-ID: <373143.c2595316616@nixpkgs.nixlore.dev>
In-Reply-To: <373143@nixpkgs.nixlore.dev>
References: <373143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373143#issuecomment-2595316616
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is more of a documentation issue. Took me some time to figure this out: include `usrBinEnv` in `content`:
```
... 
  content = [ dockerTools.usrBinEnv ... ];
...
```

(also `dockerTools.caCertificates` is rather useful, in case someone accidentally notices this :) )
