From: "soulwhisper" <soulwhisper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: FAILED tests/test_test_fixtures.py
Date: Mon, 31 Mar 2025 10:30:20 +0000
Message-ID: <394862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394862
X-GitHub-Login: soulwhisper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

build error shows below
```shell
2025-03-31T08:09:12.6983881Z error: builder for '/nix/store/1mjws0w7p7wfzywly97980ppza4j8b4d-homeassistant-2025.3.4.drv' failed with exit code 1;
2025-03-31T08:09:12.6984580Z        last 25 log lines:
2025-03-31T08:09:12.6984893Z        > hass = <HomeAssistant RUNNING>
2025-03-31T08:09:12.6985342Z        > translations_once = <unittest.mock._patch object at 0x7fffc42d6970>
2025-03-31T08:09:12.6985759Z        >
2025-03-31T08:09:12.6986210Z        >     async def test_evict_faked_translations(hass: HomeAssistant, translations_once) -> None:
2025-03-31T08:09:12.6987038Z        >         """Test the evict_faked_translations fixture."""
2025-03-31T08:09:12.6987571Z        >         cache: translation._TranslationsCacheData = translations_once.kwargs["return_value"]
2025-03-31T08:09:12.6988077Z        >         fake_domain = "test"
2025-03-31T08:09:12.6988421Z        >         real_domain = "homeassistant"
2025-03-31T08:09:12.6988753Z        >     
2025-03-31T08:09:12.6989118Z        >         # Evict the real domain from the cache in case it's been loaded before
2025-03-31T08:09:12.6989587Z        >         cache.loaded["en"].discard(real_domain)
2025-03-31T08:09:12.6989933Z        >     
2025-03-31T08:09:12.6990464Z        > >       assert fake_domain not in cache.loaded["en"]
2025-03-31T08:09:12.6991118Z        > E       AssertionError: assert 'test' not in {'auth', 'automation', <Platform.CAMERA: 'camera'>, 'cloud', 'conversation', 'ffmpeg', ...}
2025-03-31T08:09:12.6991843Z        >
2025-03-31T08:09:12.6992692Z        > cache      = _TranslationsCacheData(loaded={'en': {'test_domain', 'light', 'lock', 'test', 'mjpeg', 'sun', 'automation', 'switch', ....totp.title': 'TOTP'}}, 'conversation': {'conversation': {'component.conversation.conversation.agent.done': 'Done'}}}})
2025-03-31T08:09:12.6993773Z        > fake_domain = 'test'
2025-03-31T08:09:12.6994094Z        > hass       = <HomeAssistant RUNNING>
2025-03-31T08:09:12.6994451Z        > real_domain = 'homeassistant'
2025-03-31T08:09:12.6994887Z        > translations_once = <unittest.mock._patch object at 0x7fffc42d6970>
2025-03-31T08:09:12.6995307Z        >
2025-03-31T08:09:12.6995601Z        > tests/test_test_fixtures.py:98: AssertionError
2025-03-31T08:09:12.6996029Z        > =========================== short test summary info ============================
2025-03-31T08:09:12.7004034Z        > FAILED tests/test_test_fixtures.py::test_evict_faked_translations - AssertionError: assert 'test' not in {'auth', 'automation', <Platform.CAMER...
2025-03-31T08:09:12.7004856Z        > ============ 1 failed, 5874 passed, 2 skipped in 106.41s (0:01:46) =============
```
### Steps to reproduce

my home-assistant config [here](https://github.com/soulwhisper/nix-config/blob/main/hosts/_modules/nixos/services/home-assistant/core/default.nix).

### Expected behaviour

build without error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

system: `x86_64-linux`
host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.20250316.a1185f4`
multi-user?: `yes`
sandbox: `yes`
version: `nix-env (Nix) 2.24.12`
nixpkgs: `/nix/store/l75sdw6vydkwaa6cfrf33h2pnzikpxm8-source`

### Notify maintainers

@fabaff @mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394862
