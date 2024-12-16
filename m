From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings button doesn't work in GSConnect extension interface (GNOME Extensions App)
Date: Mon, 16 Dec 2024 18:44:29 +0000
Message-ID: <363724.c2546378213@nixpkgs.nixlore.dev>
In-Reply-To: <363724@nixpkgs.nixlore.dev>
References: <363724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363724#issuecomment-2546378213
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, looks like the the `prefs.js` invokes a separate program:

https://github.com/GSConnect/gnome-shell-extension-gsconnect/blob/ab119d9d3e273de9f9813eb9b1449198ce2dcd00/src/prefs.js#L29

So we need to also patch https://github.com/GSConnect/gnome-shell-extension-gsconnect/blob/v58/src/gsconnect-preferences

Or we could even probably wrap that.
