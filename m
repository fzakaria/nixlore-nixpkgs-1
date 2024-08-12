From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: 1.5.0 -> 1.6.0
Date: Mon, 12 Aug 2024 16:47:14 +0000
Message-ID: <306546.c2284484876@nixpkgs.nixlore.dev>
In-Reply-To: <306546@nixpkgs.nixlore.dev>
References: <306546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306546#issuecomment-2284484876
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin @bmanuel about darwin being broken I found the issue:
After fiddling with nix + [karabiner_driverkit](https://github.com/Psych3r/driverkit) here is everything:

## History
- `Kanata` between `1.5.0` and `1.6.0` introduces this [commit](https://github.com/jtroo/kanata/commit/2fafe6852c70449d2829b55e69b16cd0edb45a66), bumping `karabiner_driverkit` crate to `1.2.0` and [bumping it](https://github.com/jtroo/kanata/commit/3bcc40af9b94da9a8caf6734a4c3bf45a95b1c3a) again to `1.3.0` before releasing the `1.6.0`
- `karabiner_driverkit` crate from `1.2.0` introduced support  for macOS version 10 and older, changing the `build.rs` adding conditional includes based on the os version. (this still is the case in `1.3.0`)

## The problem:
##### (I assume that could be people not knowing rust)
[build.rs line 12](https://github.com/psych3r/driverkit/blob/1b552cc9a0d60003605f2a69f2c2c3b46cacfc71/build.rs#L12)
```rust
if let os_info::Version::Semantic(major, minor, patch) = os_info::get().version() {
  // includes are added here
}
// here driverkit.cpp compilation is called
```
Building with nix `os_info::get().version()` returns `Unknown` which cannot be deserialized to `Semantic(...)` and being a `if let`, the `if` branch in never taken resulting in missing includes

EDIT 2024-08-12: After further investigation `os_info` create launches the `sw_vers` command for macOS, which is obviously not found when using nix to build.

---
@jian-lin @bmanuel How we proceed?
