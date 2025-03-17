From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nice-dcv-client fails
Date: Mon, 17 Mar 2025 15:55:43 +0000
Message-ID: <361129.c2730042920@nixpkgs.nixlore.dev>
In-Reply-To: <361129@nixpkgs.nixlore.dev>
References: <361129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361129#issuecomment-2730042920
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes while working on this:

- nice-dcv has been renamed to amazon dcv and is available for download here: [amazondcv.com](https://www.amazondcv.com/)
- version is pretty old, i updated to 2024
  ```
  version = "2024.0.7209-1";                                                                                                          
  src = fetchurl {                                                                                                                    
    url = "https://d1uj6qtbmh3dt5.cloudfront.net/2024.0/Clients/nice-dcv-viewer-${version}.el8.x86_64.rpm";                           
    sha256 = "sha256-wLuJFeUhx3wPbn39cWMCHw0JoH9mNSMQeCX8usyGAk4=";                                                                   
  }
  ```
- the viewer requires libssl.so.1.1, but openssl_1_1 is deprecated and marked as insecure, need to set `NIXPKGS_ALLOW_INSECURE=1`

in addition to libssl.so, it still needs:
- libicuuc.so.60
- libgstbadaudio-1.0.so.0
- libgudev-1.0.so.0
- libpulse.so.0
- libcrypt.so.1

build works after adding these, but I get `undefined symbol: rsvg_handle_get_pixbuf_and_error`. fixed by using `wrapGApp`

now `ERROR Gdk - Resource path /com/nicesoftware/DcvViewer/common/images/logo.svg is not a valid image: Unrecognized image file format`, at this point i'm giving up because i don't have time to chase it anymore, sorry. hopefully someone can use these notes..

Here's what I ended up with: https://gist.github.com/bsima/e300d0ee7cec467aa0d89994b1f55e88
