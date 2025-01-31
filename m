From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312Packages.twilio: 9.4.3 -> 9.4.4
Date: Fri, 31 Jan 2025 17:46:10 +0000
Message-ID: <378327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378327
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous version fails in staging-next as 
```
Checking runtime dependencies for twilio-9.4.3-py2.py3-none-any.whl
  - aiohttp-retry==2.8.3 not satisfied by version 2.9.0
```

Upstream proceeded to allow newer versions (https://github.com/twilio/twilio-python/pull/837) until eventually "pinning" 2.8.3 again (https://github.com/twilio/twilio-python/pull/822). The last pin is evidently without effect, as it now builds without patches against the newer aiohttp-retry.

Also re-enabled some tests that now work again.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378327
base-commit: ad3e9f5ea1651a7756c3795cb1a54b176e8a5e75
