From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota Desktop not saving credentials (better-sqlite3.node different Node.js version error)
Date: Fri, 05 Jan 2024 16:05:46 +0000
Message-ID: <278072.c1878902341@nixpkgs.nixlore.dev>
In-Reply-To: <278072@nixpkgs.nixlore.dev>
References: <278072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278072#issuecomment-1878902341
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem here is that we use the binaries offered by Tuta to package this, so we are not compiling anything. According to what I've checked, there could be two reasons:
- As we wrap the `app.asar` with Electron, the `NODE_MODULE_VERSION` from Electron might collide with the one expected by the application. Problem here is that we use the latest Electron version on nixpkgs for packaging Tutanota. You could try it from unstable to see if it works, but it is just a shot in the dark.
- Improbable, but this could be a packaging issue from Tutanota.
