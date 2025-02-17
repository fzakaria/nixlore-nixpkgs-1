From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: droidcam-obs
Date: Mon, 17 Feb 2025 18:01:16 +0000
Message-ID: <382509.c2663806536@nixpkgs.nixlore.dev>
In-Reply-To: <382509@nixpkgs.nixlore.dev>
References: <382509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382509#issuecomment-2663806536
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've rebased, and updated to `2.3.4`. Builds fine, but I haven't tested if the plugin works as intended. Please let me know if it works for you.

Build successfully, but plugin missing in obs. 
```console
20:45:31.394: os_dlopen(/nix/store/gnlyy6231dfazgdgz9n69jpj1qp1zgy6-obs-studio-plugins/lib/obs-plugins/droidcam-obs.so->/nix/store/gnlyy6231dfazgdgz9n69jpj1qp1zgy6-obs-studio-plugins/lib/obs-plugins/droidcam-obs.so): /nix/store/gnlyy6231dfazgdgz9n69jpj1qp1zgy6-obs-studio-plugins/lib/obs-plugins/droidcam-obs.so: undefined symbol: lockdownd_client_new
20:45:31.394: 
20:45:31.399: os_dlopen(/nix/store/gnlyy6231dfazgdgz9n69jpj1qp1zgy6-obs-studio-plugins/lib/obs-plugins/droidcam-obs.so->/nix/store/gnlyy6231dfazgdgz9n69jpj1qp1zgy6-obs-studio-plugins/lib/obs-plugins/droidcam-obs.so): /nix/store/gnlyy6231dfazgdgz9n69jpj1qp1zgy6-obs-studio-plugins/lib/obs-plugins/droidcam-obs.so: undefined symbol: lockdownd_client_new
20:45:31.399: 
20:45:31.399: Module '/nix/store/gnlyy6231dfazgdgz9n69jpj1qp1zgy6-obs-studio-plugins/lib/obs-plugins/droidcam-obs.so' not loaded
```
I have many other issues with the current OBS Studio in nixpkgs, so I'm not sure if this issue is in droidcam-obs or in the OBS. It looks like droidcam need `libimobiledevice` or smth?
I'll try older obs version a bit later on
