From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak NixOS service makes some apps fail to open URLs
Date: Thu, 28 Nov 2024 20:26:29 +0000
Message-ID: <359951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359951
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When the NixOS service flatpak is enabled, some apps like Spotify (and reported by others Postman) fails to open URLs with the following error message:
```
/run/current-system/sw/bin/flatpak: /nix/store/apps3xgzjr5czjsvqv1llch501w7fxf9-curl-8.10.1/lib/libcurl.so.4: version `CURL_OPENSSL_4' not found (required by /run/current-system/sw/bin/flatpak)
/run/current-system/sw/bin/flatpak: /nix/store/apps3xgzjr5czjsvqv1llch501w7fxf9-curl-8.10.1/lib/libcurl.so.4: version `CURL_OPENSSL_4' not found (required by /nix/store/q4mpgrfcr7a8i2n2cyzimmlkx5z50jj7-appstream-1.0.3/lib/libappstream.so.5)
/run/current-system/sw/bin/flatpak: /nix/store/apps3xgzjr5czjsvqv1llch501w7fxf9-curl-8.10.1/lib/libcurl.so.4: version `CURL_OPENSSL_4' not found (required by /nix/store/hl9hzprbsxdw07llrr78mdanck2ksana-ostree-2024.8/lib/libostree-1.so.1)
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Set `service.flatpak.enable = true`
2. Probably have a dbus session running, I use `dbus-session-run sway` for my desktop. (Optional)
3. Run spotify without a login.
4. Press the Log In button.

## Expected behavior

Open the browser with the URL for logging into Spotify.

## Screenshots

## Additional context

In my testing, just adding flatpak in `environment.systemPackages` makes the same behaviour.

Seems like this occurs in apps that don't use `xdg-open` to open URLs, because using `xdg-open` doesn't have those issues and even if I disable flatpak, these apps open the URL with Chromium instead of my default browser which is Zen.

https://discourse.nixos.org/t/trouble-with-apps-that-open-urls/54069

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241110.aebe249`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/bbdy3rh57z41in83s2g0vl8gp7y603ia-source`
 ```
## Notify maintainers

@bobby285271 @io12

Seems the flatpak package maintainers list is empty, so I'll notify you as you have commited to the flatpak module, sorry in advance if you don't want to involve.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359951
