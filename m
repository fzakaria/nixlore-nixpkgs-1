From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Mon, 20 Nov 2023 18:39:52 +0000
Message-ID: <267693.c1819609946@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1819609946
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem I see with umask, and also chmod, is that those are imperative interventions. If we can get this issue resolved with declarative means, for example with `RuntimeDirectoryMode` than that would be a lot better.

I also considered that, but it interacts with `networking.wireless.userControlled` because the supplicant's control socket(s) are also under the state directory.
Either the access control must be done at the file level (rather than the surrounding directory) or the control socket and config file must be in separate directories.

This is a concern because in the supplicant's security model, access to the control socket does not entail access to the whole configuration AFAIK; for instance, PSKs are not exposed:
```
$ wpa_cli
> get_network 41 psk
*
```
