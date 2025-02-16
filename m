From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Sun, 16 Feb 2025 12:40:25 +0000
Message-ID: <382369.c2661414290@nixpkgs.nixlore.dev>
In-Reply-To: <382369@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369#issuecomment-2661414290
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can see that node is attached to the port from pid 7231 that will probably be the elm-land process. But chrome is stuck in CLOSE_WAIT which I believe suggests the server closed the connection but chrome did not. What is a bit sus is that server is on ipv4 while chrome is connecting via ipv6. But I'm not an expert on networking especially in macos - But my guess is that problem is not with the package.

if you have non nixified version running locally you can compare what that does. It might be attaching to the port using ipv6 perhaps? I **think** you maybe can even fix this in your hostfile - maybe you're not binding localhost to ipv4 address. I would also definitely try accessing http://127.0.0.1:1234 directly.
