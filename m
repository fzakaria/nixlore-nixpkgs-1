From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help resolving node-gyp issue for new package (scrypted)
Date: Tue, 14 Jan 2025 15:50:00 +0000
Message-ID: <372605.c2590308466@nixpkgs.nixlore.dev>
In-Reply-To: <372605@nixpkgs.nixlore.dev>
References: <372605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372605#issuecomment-2590308466
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can download things from the internet, but you'll have to specify the output hash after you download your inputs. This is known as a fixed-output derivation (this is how our source fetchers like Github, etc. work). Here is a good intro to it: https://bmcgee.ie/posts/2023/02/nix-what-are-fixed-output-derivations-and-why-use-them/

Here's an example recently where Caddy needs to download and build plugins: https://github.com/NixOS/nixpkgs/blob/90a1f92f876b721cd55e19ded9efcdbb1e24e102/pkgs/by-name/ca/caddy/plugins.nix#L79-L81

Here's the manual reference for `outputHash`: https://nix.dev/manual/nix/2.24/language/advanced-attributes#adv-attr-outputHash
