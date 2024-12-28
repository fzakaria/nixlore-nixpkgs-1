From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Sat, 28 Dec 2024 11:02:03 +0000
Message-ID: <344875.c2564296698@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2564296698
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great progress everyone!
Unfortunately I still can't connect. After entering my credentials it hangs at "Gathering streaming requirements".
`NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/9923fc53b939a75fc5d7fabbfa61ddcd37aa7315#aws-workspaces`
Logs confirm this is about `dcvclient`:
```
2024-12-28T10:41.53Z [ Native ]: [INFO] Received stream request. Action = "STREAM"
2024-12-28T10:41.53Z [ Native ]: [INFO] Launching dcvclient...
2024-12-28T10:41.53Z [ Web    ]: [INFO] Received Stream response details from Solo {"Version":"1.0","Action":"STREAM","ActionType":"RESPONSE","Payload":{"ExceptionType":"ProcessLaunchFailure","ErrorCode":"1","ErrorMessage":"Unable to launch dcvclient"}}
2024-12-28T10:41.53Z [ Web    ]: [ERROR] Failed to get Streaming details from native client {"ExceptionType":"ProcessLaunchFailure","ErrorCode":"1","ErrorMessage":"Unable to launch dcvclient"}
```
This is on NixOS 24.05 (will upgrade to 24.11 soon)
