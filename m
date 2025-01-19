From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.123.0 -> 1.124.2
Date: Sun, 19 Jan 2025 14:34:49 +0000
Message-ID: <371942.c2600887176@nixpkgs.nixlore.dev>
In-Reply-To: <371942@nixpkgs.nixlore.dev>
References: <371942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371942#issuecomment-2600887176
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! So my approach was correct but `npmConfigHook` is run in `postPatch`. I asked immich to update their version of `node-addon-api` in `package-lock.json`: [immich-app/immich#15438](https://github.com/immich-app/immich/pull/15438)

There seems to be another dependency of theirs that needs the 5er version. I don't know how npm handles such conficts...

Edit: haha... i didn't look at your PR. Now I see how it's done :P. I still wonder why the sharp dependency doesn't enforce that version of the addon api though....

Edit edit: So it's a devDependency of sharp... is there a way to get nix to care about that (transitively through the immich package)? I guess adding it to immich is fine if they're cool with it.
