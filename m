From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: orjson: security issues =<3.13.0
Date: Fri, 11 Dec 2026 12:44:06 +0000
Message-ID: <600777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600777
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3930)

## [CVE-2026-120506](https://tracker.security.nixos.org/suggestions/by-id/88447) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120506))

**Out-of-bounds write vulnerability in orjson's compact serializer**
Out-of-bounds write in the compact serializer of orjson. In affected releases through 3.11.9 the flaw is in Formatter::end_array; in versions 3.12.0 and 3.13.0 it is in CompactFormatter::array_close. Affected versions include orjson 3.10.6 through 3.13.0 on all platforms, together with certain 3.8.x wheels published on PyPI: 3.8.4 through 3.8.9 on macOS and glibc-based Linux (manylinux), 3.8.4 through 3.8.6 on musl-based Linux (musllinux), and 3.8.4 and 3.8.6 on Windows. In versions 3.10.6 through 3.13.0 the buffer-capacity checks performed before writing each closing ] are implemented as debug_assert! calls, which are compiled out in release builds and provide no protection; the affected 3.8.x wheels omit the capacity check entirely. When nested JSON arrays are serialized, they can consume the pre-reserved buffer space, causing closing brackets to be written beyond the allocated buffer boundary and producing a heap buffer overflow.

### References

- https://github.com/ijl/orjson
- https://codeberg.org/ijl/orjson
- https://pypi.org/project/orjson/
- https://kb.cert.org/vuls/id/691395

## [CVE-2026-111182](https://tracker.security.nixos.org/suggestions/by-id/91280) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-111182))

**JSON Key Substitution Through Hash Collisions**
Affects orjson 2.0.10 through 3.13.0. orjson.loads() caches JSON object keys by their 64-bit hashes. Releases beginning with 3.10.6 use XXH3, while earlier releases use WyHash or AHash; none of these hash functions are cryptographically secure. In all affected versions, the decoder reuses a cached key on a hash match without comparing the key strings. An attacker can supply a colliding key and thus poison the cache, causing the decoder to assign a value to the wrong field within the same document or in a later request handled by the same process. This can overwrite or hide a field used for authorization, potentially bypassing access controls even when the application first verifies a signature over the byte-level contents as in a JWT.

Unfixed in upstream orjson as of 3.13.0. We are not aware of evidence of exploitation in the wild.

### References

- [Trail of Bits advisory](http://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/)
- [Key lookup in orjson 2.0.10](https://github.com/ijl/orjson/blob/8cc10c8689e862ad7c17bd22c3879127094c7cdd/src/decode.rs#L195-L216)
- [Key lookup in orjson 3.13.0](https://github.com/ijl/orjson/blob/bd00937c5c46ab20eb5d7fe1cfc034b906c4578f/src/deserialize/pyobject.rs#L6-L36)

## [CVE-2026-111186](https://tracker.security.nixos.org/suggestions/by-id/91897) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-111186))

**Heap Buffer Overflow When Serializing Mixed Arrays**
Affects orjson 3.12.0 and 3.13.0. The default compact serializer reserves output space for a Python list or tuple before writing its elements. Encoded strings can consume the space reserved for subsequent numbers, which the serializer writes without rechecking the remaining capacity in release builds. An attacker who can cause a service to serialize a crafted list of strings followed by numbers with orjson.dumps() can trigger a heap buffer overflow. The overflow can crash the process or disclose data from an earlier request in the returned JSON. With a suitable heap layout, subsequent use of a corrupted object can also allow the attacker to execute arbitrary code.

Unfixed in upstream orjson as of 3.13.0. We are not aware of evidence of exploitation in the wild.

### References

- [Trail of Bits advisory](http://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/)
- [Float write in orjson 3.13.0](https://github.com/ijl/orjson/blob/bd00937c5c46ab20eb5d7fe1cfc034b906c4578f/src/serialize/writer/num.rs#L76-L86)
- [Array serialization in orjson 3.12.0](https://github.com/ijl/orjson/blob/6737895a1a4e3e26df0569a40147893a786f9a58/src/serialize/writer/container.rs#L150-L170)

## [CVE-2026-111189](https://tracker.security.nixos.org/suggestions/by-id/92005) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-111189))

**Use-After-Free Read When Decoding a Released Memoryview**
Affects orjson 3.5.0 through 3.13.0. orjson.loads() reads the buffer address and length from a C-contiguous memoryview without checking whether the view has been released. If an application erroneously passes a released view after its backing storage has been freed, the decoder reads through a dangling pointer. This can crash the process or, if the allocator has reused the storage for another request, disclose that request’s data to the caller.

Unfixed in upstream orjson as of 3.13.0. We are not aware of evidence of exploitation in the wild.

### References

- [Python’s memoryview.release() contract](https://docs.python.org/3.12/library/stdtypes.html#memoryview.release)
- [Trail of Bits advisory](http://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/)
- [Buffer access in orjson 3.13.0](https://github.com/ijl/orjson/blob/bd00937c5c46ab20eb5d7fe1cfc034b906c4578f/src/ffi/pymemoryview.rs#L73-L94)
- [CPython’s release check in memory_getbuf()](https://github.com/python/cpython/blob/e56f86fb6cc7cf14c255d88465e9d51f6e977b4c/Objects/memoryobject.c#L1574-L1582)
- [Memoryview input in orjson 3.5.0](https://github.com/ijl/orjson/blob/1d9ee1c3f98c2391561595aba1a4f66e5c453e91/src/deserialize/deserializer.rs#L34-L47)

## Affected packages

- `python313Packages.orjson` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.orjson+in%3Atitle))
  - 3.13.0@master
  - 3.11.7@release-26.05
  - 3.13.0@release-26.11
- `python314Packages.orjson` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.orjson+in%3Atitle))
  - 3.13.0@master
  - 3.11.7@release-26.05
  - 3.13.0@release-26.11

## Affected package maintainers

@misuzu

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600777
