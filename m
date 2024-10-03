From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: use rfc42 for nginx virtualhosts
Date: Thu, 03 Oct 2024 23:07:10 +0000
Message-ID: <346272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346272
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've had to get into nginx setup for a personal website, past the copy/paste nixos wiki thing. 
1. A first comment  is that the nginx checks (apparently `nginx -t`) is run as part of a PreExec step of the systemd unit. I wonder if it oculd be made a checkInstallPhase ? (naive question maybe). Asking because I find issues after deploying my server and I would rather find them earlier during the build
2. The submodule for virtualhost doesn't use rfc42 ("freeform" settings) so for instance `proxy_pass` becomes `proxyPass` in nixpkgs. I like the one-to-one mapping allowed by freeform settings so I wanted to propose that conversion. It makes nixpkgs less intimidating and you can grep `proxy_pass` in nixpkgs with less prior knowledge about it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346272
