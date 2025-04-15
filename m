From: "BaerLKR" <BaerLKR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services/matrix-synapse: matrix-synapse-register_new_matrix_user is passed multiple config files
Date: Tue, 15 Apr 2025 16:10:17 +0000
Message-ID: <398899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398899
X-GitHub-Login: BaerLKR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The script is passed multiple config files with the `-c` flag but it only reads one (I think [this](https://github.com/element-hq/synapse/blob/ae701e17090324ea5182450f42fbc9cfa9352835/synapse/_scripts/register_new_matrix_user.py#L254) is the reason for that). So when using the script on my server where I also pass some `extraConfigFiles` it only reads one file and errors because it was not passed the secret. 
I solved this by manually finding the store path of the generated config files and manually calling the raw script that is packaged with synapse.

### Steps to reproduce

have some extra paths in `services.matrix-synapse.extraConfigFiles`

### Expected behaviour

I don't really know what would be the correct version to handle multiple files when the script only supports one. But for my the issue was that the secret was not provided so maybe that config file is enough (it was for me) but this is probably not true for everyone.

### Screenshots

_No response_

### Relevant log output

```console
# error when running the script
No 'registration_shared_secret' or 'registration_shared_secret_path' defined in config.
```

### Additional context

This is the script generated on my server
```bash
#!/nix/store/xxxxx-bash-5.2p37/bin/bash
exec /nix/store/xxxxx-matrix-synapse-wrapped-1.128.0/bin/register_new_matrix_user \
  $@ \
  -c /nix/store/xxxxx-homeserver.yaml -c /run/secrets/matrix-synapse/homeserver-yaml -c /nix/store/xxxxx-extraSynapseConfig \
  "http://localhost:8008/"
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@Ma27 
@fadenb 
@mguentner 
@NickCao 
@teutat3s 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398899
