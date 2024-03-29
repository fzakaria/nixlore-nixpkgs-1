From: "eflanagan0" <eflanagan0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teck-programmer
Date: Fri, 29 Mar 2024 13:00:08 +0000
Message-ID: <292529.c2027218465@nixpkgs.nixlore.dev>
In-Reply-To: <292529@nixpkgs.nixlore.dev>
References: <292529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292529#issuecomment-2027218465
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

teck-programmer last release was 9 years ago. That project specifies [`usb@1`](https://github.com/m-ou-se/teck-programmer/blob/212c81869ead1f2691b5d5a49929144973890fd4/package.json#L14).

From what I understand of the error, the [node-usb dependency](https://www.npmjs.com/package/usb) requires native bindings to OS USB libraries. `libusb` for GNU/Linux.  The C++ errors look like header file incompatibilities. 

Thus, it does seem like an upstream incompatibility. 

Perhaps we mark the package as broken?
