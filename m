From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: Support 32-bit portability
Date: Fri, 23 Aug 2024 00:07:13 +0000
Message-ID: <326948.c2305943431@nixpkgs.nixlore.dev>
In-Reply-To: <326948@nixpkgs.nixlore.dev>
References: <326948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326948#issuecomment-2305943431
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zhaofengli I'm sorry I'm struggling to figure out how to do this, I keep running into infinite recursion.

For reference, the `builtins.toJSON` line gives the following
```console
$ nix build .#test
$ jq < result/etc/foo 
{
  "environment": {
    "ldso": "/nix/store/s76k7qxy3jj6giv2fzmlx5gycdc6ayy7-nix-ld-1.2.3/libexec/nix-ld",
    "pathsToLink": [
      "/share/nix-ld-x86_64-linux"
    ],
    "systemPackages": [
      "/nix/store/46wx8bbsdfb8r21wj6ddb85j4jkjzxc4-ld-library-path"
    ],
    "variables": {
      "NIX_LD_LIBRARY_PATH_x86_64_linux": "/run/current-system/sw/share/nix-ld-x86_64-linux/lib",
      "NIX_LD_x86_64_linux": "/run/current-system/sw/share/nix-ld-x86_64-linux/lib/ld.so"
    }
  },
  "programs": {
    "nix-ld": {
      "systems": {
        "x86_64-linux": {
          "libraries": [
            "/nix/store/rc18a8k50zmrif61250sfidkqvlg41ln-zlib-1.3.1",
            "/nix/store/w6ggciw9mj6r6w332dclhibwmyyv1v67-zstd-1.5.6-bin",
            "/nix/store/3s3rjkl3mx05wp0lmxgwkaqhbz9sy6kk-gcc-13.3.0",
            "/nix/store/did64gsb4sn6xvylw6cswa7697avdrsb-curl-8.8.0-bin",
            "/nix/store/ppfzl2wqzs7ljfj0dxypcvrhr9x6ka3f-openssl-3.0.14-bin",
            "/nix/store/f6vjq8dl0z6x1k7sxvzwnisbncbafnjy-attr-2.5.2-bin",
            "/nix/store/adjqi4kf1k736g7fz23hdqsk39zyjzf8-libssh-0.10.6",
            "/nix/store/wr6x94hzs5ggmpql0qx5j8q2rpfrhm7q-bzip2-1.0.8-bin",
            "/nix/store/iyaxbb5c472akzpbsn3wpmfmh8xzw7k4-libxml2-2.12.7-bin",
            "/nix/store/9xw9hxlmxkjcv02x9d4wrj3sl8gwmkl9-acl-2.3.2-bin",
            "/nix/store/8kd6icdk2025jmvhvxhi6rc3ahhj2qc4-libsodium-1.0.20",
            "/nix/store/kwa0akdagjw0hmv3mam65gmz8f1v8c8k-util-linux-2.39.4-bin",
            "/nix/store/0rlbqq6p9wwb7wbn5vnpck40c76czid3-xz-5.6.2-bin",
            "/nix/store/sbqf71kqhlgaff1ajd8zak09g4wn8ymd-systemd-255.6"
          ]
        }
      }
    }
  }
}
```
but if I uncomment the `# recursive` at the bottom of the WIP commit's `nix-ld.nix`, then I get an infinite recursion, even if I remove the `programs.nix-ld.systems.${system}.libraries` bit.
