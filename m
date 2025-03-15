From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add option for cert.pem and use dynamic user
Date: Sat, 15 Mar 2025 16:44:36 +0000
Message-ID: <383499.c2726777048@nixpkgs.nixlore.dev>
In-Reply-To: <383499@nixpkgs.nixlore.dev>
References: <383499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383499#issuecomment-2726777048
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this pr broke my config in 3 different ways:
- missing certificatefile (as above)
- removing user and group settings? currently colmena chowns my credentials file to cloudflared and it was working fine. its tricky with dynamicuser- we could default to dynamicuser if they are null, why was this option removed?
- now hardcodes credentials path to `/run/credentials/cloudflared-tunnel-${name}.service/credentials.json` ignoring path in config

i see the first is reverted already but latter two points also need reverting imo
