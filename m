From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 20 Jan 2025 21:25:07 +0000
Message-ID: <374771.c2603248251@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2603248251
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu 
I could get the test to pass with:
```
RUSTFLAGS='-C link-arg=-Wl,-rpath,/nix/store/9bfw268g1027wg88b882ljhbjlqmmc2j-vulkan-loader-1.3.296.0/lib -C link-arg=-Wl,-rpath,/nix/store/5s1qvxmp4bgdzi6yq9fqfzizw01jf2mp-libdrm-2.4.124/lib -C link-arg=-Wl,--add-needed,/nix/store/9bfw268g1027wg88b882ljhbjlqmmc2j-vulkan-loader-1.3.296.0/lib/libvulkan.so -C link-arg=-Wl,--add-needed,/nix/store/5s1qvxmp4bgdzi6yq9fqfzizw01jf2mp-libdrm-2.4.124/lib/libdrm.so' cargo insta test
```
(the failing test is an [insta](https://insta.rs/docs/cli/) test so `cargo insta test` to run all insta tests)

But we run `patchelf` after `cargo test` which is why it won't pass in the Nix package. I guess I could get it work by passing `RUSTFLAGS` to `buildRustPackage` ~then we probably wouldn't need `patchelf` anymore~. Let me know what you think.
