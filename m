From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pywalfox-native: `pywalfox install` fails
Date: Tue, 16 Jan 2024 19:45:57 +0000
Message-ID: <281377.c1894403576@nixpkgs.nixlore.dev>
In-Reply-To: <281377@nixpkgs.nixlore.dev>
References: <281377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281377#issuecomment-1894403576
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auctumnus Hi! The pywalfox install isn't exactly nix/NixOS friendly + imperative in nature ... and since the only important part that it does is copying a manifest file I usually just do it myself. For example here is my personal home-manager module for inspiration https://github.com/tsandrini/tensorfiles/blob/main/parts/modules/home-manager/services/pywalfox-native.nix 

I'm not exactly sure how to cover every case since for some people the path to the manifest should be `/usr/lib/mozilla/native-messaging-hosts` (root install) and `.mozilla/native-messaging-hosts` for others that either only use home-manager or just want it installed in the userspace only, which is inaccessible to simple nix setups. I could try putting it in the former path and see if it works for the latter mentioned cases I guess?

I'll later try debugging the latter cases with the global path, but I remember running into issues while trying to implement this and ultimately just giving up and writing the hm module instead.
