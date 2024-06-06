From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Detecting version in derivation based on source rev.
Date: Thu, 06 Jun 2024 06:21:41 +0000
Message-ID: <317663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317663
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just recently, I had an idea that fetchers could provide version information. The benefit of this is with the `finalAttrs` strategy of updates, it could be less boilerplate work to specify the new version. It may be possible that a source URL could be automatically figured out so only the hash, version, pname, various build inputs, and the metadata could be provided. This would also allow for a simpler fetching interface for new derivations.

## Examples

### Overlaying

```nix
prev.hello.overrideAttrs (final: prev: {
  src = prev.src.overrideAttrs (f: p: {
    rev = "ref/tags/1.2.3";
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  });
})
```

This would use a fetcher from the previous version of `hello`. The `src` would be updated in such a way that `ref/tags/1.2.3` would become `1.2.3` in the version. Git based updates could provide the version like `0-git+AAAAAAA`.

#### Simplified derivation

```nix
stdenv.mkDerivation (finalAttrs: {
  pname = "hello";
  version = "1.2.3";
  hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

  meta = {
    description = "Hello, world";
    homepage = "https://example.com";
    license = with lib.licenses; [ AnAwesomeLicense ];
    maintainers = with lib.maintainers; [ Me ];
    source = lib.sources.github "example-org/hello";
  };
})
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317663
