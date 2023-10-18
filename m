From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pleroma mogrify upload filter doesn't work together with other filters
Date: Wed, 18 Oct 2023 08:18:39 +0000
Message-ID: <261779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261779
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I enabled Mogrify filter together with Dedupe and AnonymizeFilename. If I upload an image, the mogrify filter is ignored and the full resolution image is published.

If I disable all other filters and leave only Mogrify anabled, then it works correctly, as expected.

I couldn't find anything useful in the logs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable [ Pleroma.Upload.Filter.Dedupe, Pleroma.Upload.Filter.AnonymizeFilename, Pleroma.Upload.Filter.Mogrify ] in that order.
2. Set some mogrify arguments like: {"format", "jpg"}, {"define", "jpeg:extent=128kb"}
3. upload a big image
4. the image is not processed by mogrify and is still big

### Expected behavior
I would like to enable Dedupe, AnonymizeFilename and Mogrify together as normal.

### Screenshots

Part of my config:
```
config :pleroma, Pleroma.Upload,
  uploader: Pleroma.Uploaders.Local,
  filters: [
    Pleroma.Upload.Filter.Dedupe,
    Pleroma.Upload.Filter.AnonymizeFilename,
    Pleroma.Upload.Filter.Mogrify
  ],
  link_name: true

config :pleroma, Pleroma.Uploaders.Local, uploads: "/var/lib/pleroma/uploads/"

config :pleroma, Pleroma.Upload.Filter.Mogrify,
  args: [
    "strip",
    "auto-orient",
    {"format", "jpg"},
    {"resize", "2073600@>"},
    {"define", "jpeg:extent=512kb"}
  ]
```
### Notify maintainers

@NinjaTrappeur @yu-re-ka @Kloenk @yayayayaka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57-hardened1, NixOS, 23.05 (Stoat), 23.05.4362.6f87c4d764f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05-small, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261779
