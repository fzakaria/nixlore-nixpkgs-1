From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.diagrams: 0.23.3 -> 0.23.4
Date: Sun, 05 Nov 2023 12:11:11 +0000
Message-ID: <265632.r1713973400@nixpkgs.nixlore.dev>
In-Reply-To: <265632@nixpkgs.nixlore.dev>
References: <265632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265632#pullrequestreview-1713973400
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Tested via `nix run nixpkgs#nixpkgs-review -- pr 265632`

Generating diagrams works. I checked out some of the newly added node types: Centrifugo and Mimir.

```python
from diagrams import Diagram
from diagrams.onprem.monitoring import Mimir
from diagrams.onprem.messaging import Centrifugo

with Diagram("Junk", show=True, filename="my_diagram2", outformat="png"):
    Centrifugo("aggregate") >> Mimir("telemetry")
```

![my_diagram2](https://github.com/NixOS/nixpkgs/assets/49227/5cc9e290-a0a5-4225-969a-c8c8b56105bc)

Reviewed-by: addict3d <addict3d@users.noreply.github.com>
