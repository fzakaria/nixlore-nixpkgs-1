From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frigate: 0.15.1 doesn't work with Frigate+
Date: Tue, 29 Apr 2025 12:43:30 +0000
Message-ID: <402813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402813
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When the frigate service is started I get this error
```
FileNotFoundError: [Errno 2] No such file or directory: '/var/cache/frigate/model_cache/xxxxx3eb648c2e3904593a6aaffxxxxx'
```
where `xxxxx3eb648c2e3904593a6aaffxxxxx` is my Frigate+ model id like in

### Steps to reproduce

Configure a Frigate+ model
```nix
frigate = {
  enable = true;
  settings = {
    model = {
      path = "plus://xxxxx3eb648c2e3904593a6aaffxxxxx";
    };
  };
};
```
### Expected behaviour

Frigate should be able to download and use Frigate+ models

### Screenshots

_No response_

### Relevant log output
```console
Apr 29 14:20:10 smarthome frigate[93463]: Traceback (most recent call last):
Apr 29 14:20:10 smarthome frigate[93463]:   File "<frozen runpy>", line 198, in _run_module_as_main
Apr 29 14:20:10 smarthome frigate[93463]:   File "<frozen runpy>", line 88, in _run_code
Apr 29 14:20:10 smarthome frigate[93463]:   File "/nix/store/lrifzdq509w8ipgw462as2s5isbpqlwa-frigate-0.15.1/lib/python3.12/site-packages/frigate/__main__.py", line 64, in <module>
Apr 29 14:20:10 smarthome frigate[93463]:     main()
Apr 29 14:20:10 smarthome frigate[93463]:   File "/nix/store/lrifzdq509w8ipgw462as2s5isbpqlwa-frigate-0.15.1/lib/python3.12/site-packages/frigate/__main__.py", line 35, in main
Apr 29 14:20:10 smarthome frigate[93463]:     config = FrigateConfig.load(install=True)
Apr 29 14:20:10 smarthome frigate[93463]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Apr 29 14:20:10 smarthome frigate[93463]:   File "/nix/store/lrifzdq509w8ipgw462as2s5isbpqlwa-frigate-0.15.1/lib/python3.12/site-packages/frigate/config/config.py", line 657, in load
Apr 29 14:20:10 smarthome frigate[93463]:     return FrigateConfig.parse(f, **kwargs)
Apr 29 14:20:10 smarthome frigate[93463]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Apr 29 14:20:10 smarthome frigate[93463]:   File "/nix/store/lrifzdq509w8ipgw462as2s5isbpqlwa-frigate-0.15.1/lib/python3.12/site-packages/frigate/config/config.py", line 685, in parse
Apr 29 14:20:10 smarthome frigate[93463]:     return cls.parse_object(config, **context)
Apr 29 14:20:10 smarthome frigate[93463]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Apr 29 14:20:10 smarthome frigate[93463]:   File "/nix/store/lrifzdq509w8ipgw462as2s5isbpqlwa-frigate-0.15.1/lib/python3.12/site-packages/frigate/config/config.py", line 695, in parse_object
Apr 29 14:20:10 smarthome frigate[93463]:     return cls.model_validate(
Apr 29 14:20:10 smarthome frigate[93463]:            ^^^^^^^^^^^^^^^^^^^
Apr 29 14:20:10 smarthome frigate[93463]:   File "/nix/store/6xg9l2dhh1bsg6rr5lwf61g39n7whphc-python3.12-pydantic-2.11.1/lib/python3.12/site-packages/pydantic/main.py", line 693, in model_validate
Apr 29 14:20:10 smarthome frigate[93463]:     return cls.__pydantic_validator__.validate_python(
Apr 29 14:20:10 smarthome frigate[93463]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Apr 29 14:20:10 smarthome frigate[93463]:   File "/nix/store/lrifzdq509w8ipgw462as2s5isbpqlwa-frigate-0.15.1/lib/python3.12/site-packages/frigate/config/config.py", line 588, in post_validation
Apr 29 14:20:10 smarthome frigate[93463]:     self.model.check_and_load_plus_model(self.plus_api)
Apr 29 14:20:10 smarthome frigate[93463]:   File "/nix/store/lrifzdq509w8ipgw462as2s5isbpqlwa-frigate-0.15.1/lib/python3.12/site-packages/frigate/detectors/detector_config.py", line 127, in check_and_load_plus_model
Apr 29 14:20:10 smarthome frigate[93463]:     with open(self.path, "wb") as f:
Apr 29 14:20:10 smarthome frigate[93463]:          ^^^^^^^^^^^^^^^^^^^^^
Apr 29 14:20:10 smarthome frigate[93463]: FileNotFoundError: [Errno 2] No such file or directory: '/var/cache/frigate/model_cache/d5c003eb648c2e3904593a6aafff6905'
Apr 29 14:20:11 smarthome systemd[1]: frigate.service: Main process exited, code=exited, status=1/FAILURE
```
### Additional context

In Frigate 0.14.0 I had to mount `/var/lib/frigate/config` to `/config` to make Frigate+ work.

In 0.15.x the way directories are replaced by Nix has changed.

I tried to create the `model_cache` directory in `/var/cache/frigate/` manually, but after starting the frigate service, the directory had vanished.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250423.8a2f738`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source`

### Notify maintainers

~@r-ryantm~ @mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402813
