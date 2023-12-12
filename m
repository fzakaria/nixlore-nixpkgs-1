From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5004 -> 1.7.5318
Date: Tue, 12 Dec 2023 23:58:46 +0000
Message-ID: <273330.c1853049988@nixpkgs.nixlore.dev>
In-Reply-To: <273330@nixpkgs.nixlore.dev>
References: <273330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273330#issuecomment-1853049988
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That wayland env seems to just be for the upstream appimage. Wayland is still enabled by default in the cmake flags between these two version.

```
option(WAYLAND_API "Enable Wayland support" ON)
```

And from nixpkgs-review build log

```
-- Found Wayland_Client: /nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib/libwayland-client.so (found version "1.22.0") 
-- Found Wayland_Egl: /nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib/libwayland-egl.so (found version "18.1.0") 
-- Found Wayland: /nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib/libwayland-client.so;/nix/store/pdgavpdmzfwf90k46ybca08bwlc3hzdc-wayland-1.22.0/lib/libwayland-egl.so (found version "1.22.0") found components: Egl
```

On KDE I get the wayland app icon when running `pcsx2-qt`
