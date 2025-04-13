From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.3.3 -> 2.4.0, add maintainer
Date: Sun, 13 Apr 2025 19:40:26 +0000
Message-ID: <383092.c2800093477@nixpkgs.nixlore.dev>
In-Reply-To: <383092@nixpkgs.nixlore.dev>
References: <383092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383092#issuecomment-2800093477
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the dependency chain, I do not think it likely for the libsoup 2.4 to contaminate the process space:

```ShellSession
$ nix why-depends  --all --precise .#gst_all_1.gst-plugins-bad .#libsoup_2_4
/nix/store/2n83imxvsvz6wvikqf92121x3zpj306i-gst-plugins-bad-1.24.10
└───lib/libgstwebrtcnice-1.0.so.0.2410.0: …streamer-1.24.10/lib:/nix/store/cgl5sjvbg8smql87r9mf0n5vqcp27bc2-libnice-0.1.22/lib:/nix/store/r…
    → /nix/store/cgl5sjvbg8smql87r9mf0n5vqcp27bc2-libnice-0.1.22
    └───lib/libnice.so.10.14.0: …hh8-gnutls-3.8.9/lib:/nix/store/fb040iayf2qxazqhyxym80ab4jbqsvgy-gupnp-igd-1.2.0/lib:/nix/store/…
        → /nix/store/fb040iayf2qxazqhyxym80ab4jbqsvgy-gupnp-igd-1.2.0
        ├───lib/libgupnp-igd-1.0.so.4.2.1: …3ij9-glib-2.82.5/lib:/nix/store/idjfhdy33jihklwvipybnjjxg8idf3v7-gssdp-1.4.1/lib:/nix/store/kc4n…
        │   → /nix/store/idjfhdy33jihklwvipybnjjxg8idf3v7-gssdp-1.4.1
        │   └───lib/libgssdp-1.2.so.0.104.1: …3ij9-glib-2.82.5/lib:/nix/store/n5zlckilylcj90xj2z6kf6av7dig72pa-libsoup-2.74.3/lib:/nix/store/r…
        │       → /nix/store/n5zlckilylcj90xj2z6kf6av7dig72pa-libsoup-2.74.3
        └───lib/libgupnp-igd-1.0.so.4.2.1: …f3v7-gssdp-1.4.1/lib:/nix/store/kc4nhp41xn4g9v0nafhqfwzs379a61z5-gupnp-1.4.4/lib:/nix/store/rmy6…
            → /nix/store/kc4nhp41xn4g9v0nafhqfwzs379a61z5-gupnp-1.4.4
            ├───lib/libgupnp-1.2.so.1.104.4: …7-libxml2-2.13.6/lib:/nix/store/n5zlckilylcj90xj2z6kf6av7dig72pa-libsoup-2.74.3/lib:/nix/store/r…
            │   → /nix/store/n5zlckilylcj90xj2z6kf6av7dig72pa-libsoup-2.74.3
            └───lib/libgupnp-1.2.so.1.104.4: …nimal-2.40.4-lib/lib:/nix/store/idjfhdy33jihklwvipybnjjxg8idf3v7-gssdp-1.4.1/lib:/nix/store/rhl3…
                → /nix/store/idjfhdy33jihklwvipybnjjxg8idf3v7-gssdp-1.4.1
```

`libgstwebrtcnice-1.0.so` is a library, not a plug-in. In Debian, the only thing using it appears to be `webrtc` plug-in:

- https://codesearch.debian.net/search?q=gstwebrtcnice&literal=1
- https://codesearch.debian.net/search?q=gstreamer-webrtc-nice-1.0&literal=1

And as this is a leaf package, there is nothing else the change could break in Nixpkgs.
