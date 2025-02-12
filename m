From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 12 Feb 2025 01:47:40 +0000
Message-ID: <265771.r2610596772@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#pullrequestreview-2610596772
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, but using voice chat (WebRTC) immediately freezes the entire process and spits this out. Eventually, the whole window will blank out

```
libsoup-ERROR **: 20:20:13.544: libsoup3 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.
```

Running `nix why-depends -f . dorion libsoup` reveals this is being pulled in by `gst-plugins-bad`

```
/nix/store/4ljvk4jlp0j1b8b2808bbh7055wz62zx-dorion-6.4.1
└───/nix/store/8isr6bmmh0fldf13yjq5yzhhli3wnank-gst-plugins-bad-1.24.10
    └───/nix/store/nlxc3x16prbbr9hp2pq3kdpgk7ghsdhj-libnice-0.1.22
        └───/nix/store/n0q6wh1c032v0cz71zslglb991684qag-gupnp-igd-1.2.0
            └───/nix/store/ia6mjw5liggs8xnqkms4knw4bj1blwj3-gssdp-1.4.1
                └───/nix/store/19r87cja0zcs7dyn83bviq22llhkrx8j-libsoup-2.74.3
```
