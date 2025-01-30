From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.15.0 -> 2.16.0
Date: Thu, 30 Jan 2025 09:00:45 +0000
Message-ID: <375309.c2623896227@nixpkgs.nixlore.dev>
In-Reply-To: <375309@nixpkgs.nixlore.dev>
References: <375309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375309#issuecomment-2623896227
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skimmed the upstream diff and it looks mostly okay:

- 2.16.0 [deprecates `no-bitmaps.conf`](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/810a300398dc93b7becca4a7f286e8999adc09a5) in favour of a more precise `no-bitmaps-except-emoji.conf` so we should we should update the NixOS module accordingly.
  - Turns out I actually missed a [modification to `no-bitmaps.conf`](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/7aa647eb9ee46d98b6172c16e9727aa2bd222627) in the [previous bump](https://github.com/NixOS/nixpkgs/pull/277627) – but that was lucky since it [broke emoji fonts without outline](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/400). The `no-bitmaps-except-emoji.conf` variant fixes that.
- Though ideally, we would use the upstream config file instead of building our own. But we do have [weird unrelated thing](https://github.com/NixOS/nixpkgs/blob/bb136ef6dc4aabfb5e222181350526ab4a0574ce/nixos/modules/config/fonts/fontconfig.nix#L148-L153) bundled in [inherited](https://github.com/NixOS/nixpkgs/commit/286b007bd327a1e8d6d1fe66702b951f2fd6e29a) from the infamous fontconfig-ultimate.
  - So that will need to be split out into a separate file first.
  - Personally, I think the `useEmbeddedBitmaps` should be removed altogether – having it `false` by default and applied to every font sounds like it could be breaking some stuff, when it is [apparently](https://gitlab.freedesktop.org/search?group_id=1174&project_id=890&scope=blobs&search=embeddedbitmap) true by default upstream.
  - This can be done later.
- https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/6ae9f7134f67b12602a2270e45e70887550c406f brought out we might want to be more careful about multiple slashes in paths.
  - This is not really an issue on Linux.
