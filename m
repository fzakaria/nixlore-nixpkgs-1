From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.ddterm: Unable to find GJS
Date: Wed, 06 Dec 2023 10:44:30 +0000
Message-ID: <271803.c1842623550@nixpkgs.nixlore.dev>
In-Reply-To: <271803@nixpkgs.nixlore.dev>
References: <271803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271803#issuecomment-1842623550
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So yeah the issue is that the launch script uses `gjs` from the path: https://github.com/ddterm/gnome-shell-extension-ddterm/blob/0a263a15a6ac82274ebf3e4f6b98e7b226e8188a/bin/com.github.amezin.ddterm#L15C1-L15C51

It does get wrapped with a binary wrapper, but this only fixed the shebang. Probably the easiest fix would be to add parameters to the wrapper which inject `gjs` into the script's `PATH`
