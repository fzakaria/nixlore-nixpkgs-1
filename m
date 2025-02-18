From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.3.3 -> 2.4.0, add maintainer
Date: Tue, 18 Feb 2025 15:00:02 +0000
Message-ID: <383092.c2665966637@nixpkgs.nixlore.dev>
In-Reply-To: <383092@nixpkgs.nixlore.dev>
References: <383092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383092#issuecomment-2665966637
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be an issue though, right?

```
❯ nix why-depends -f . luakit libsoup_3
/nix/store/5bg2kvvnsyaca22svkk71dn799w2myg6-luakit-2.4.0
└───/nix/store/7zqdxvrn2g3y72gjwbcvjw7myycv0fkz-libsoup-3.6.4
❯ nix why-depends -f . luakit libsoup_2_4
/nix/store/5bg2kvvnsyaca22svkk71dn799w2myg6-luakit-2.4.0
└───/nix/store/8isr6bmmh0fldf13yjq5yzhhli3wnank-gst-plugins-bad-1.24.10
    └───/nix/store/nlxc3x16prbbr9hp2pq3kdpgk7ghsdhj-libnice-0.1.22
        └───/nix/store/n0q6wh1c032v0cz71zslglb991684qag-gupnp-igd-1.2.0
            └───/nix/store/ia6mjw5liggs8xnqkms4knw4bj1blwj3-gssdp-1.4.1
                └───/nix/store/19r87cja0zcs7dyn83bviq22llhkrx8j-libsoup-2.74.3
```

i mean doesn't this also link against both soup2 and soup3, which is not supported?  
cant find anything that would be affected by this (the browser seemingly works fine, including video playback)  
for reference: https://github.com/NixOS/nixpkgs/pull/265771#pullrequestreview-2610596772

 its prooobably fine ...
