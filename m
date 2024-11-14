From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: migrate to new darwin SDK pattern
Date: Thu, 14 Nov 2024 05:48:01 +0000
Message-ID: <355802.c2475471208@nixpkgs.nixlore.dev>
In-Reply-To: <355802@nixpkgs.nixlore.dev>
References: <355802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355802#issuecomment-2475471208
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355802`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

  :white_check_mark: 2 packages built:

- turbo
- turbo-unwrapped

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- modrinth-app
- modrinth-app-unwrapped
- turbo
- turbo-unwrapped

The `modrinth-app` failure on x86_64-darwin is unrelated -- seems to need `apple-sdk_11`
```
  = note: Undefined symbols for architecture x86_64:
            "_kCFURLVolumeAvailableCapacityForImportantUsageKey", referenced from:
                theseus::state::dirs::DirectoryInfo::move_launcher_directory::_$u7b$$u7b$closure$u7d$$u7d$::_$u7b$$u7b$closure$u7d$$u7d$::get_disk_usage::hbc487342fc1803ca in theseus_gui-55836d69bc935bf4.theseus_gui.2d8819698a160e8a-cgu.0.rcgu.o
          ld: symbol(s) not found for architecture x86_64
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
