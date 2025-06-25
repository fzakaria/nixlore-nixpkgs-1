From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitlab-runner: extraPackages has no effect as shell executor
Date: Wed, 25 Jun 2025 21:04:50 +0000
Message-ID: <420039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420039
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When creating a shell executor runner and running a simple hello world job, I get `bash: line 164: git: command not found`. The fix seems simple, just set `services.gitlab-runner.extraPackages = with pkgs; [ git ];`, but that doesn't solve it.

### Steps to reproduce

1. Make sure `git` is NOT installed system-wide, eg. with `environment.systemPackages` 
2. Create a runner on GitLab
3. Set up the Nix service and switch to config:
```nix
  services.gitlab-runner = {
    enable = true;
    services.test = {
      # this file contains CI_SERVER_URL and CI_SERVER_TOKEN variables
      authenticationTokenConfigFile = "/path/to/tokens/file";
      executor = "shell";
    };
    extraPackages = with pkgs; [
      git
    ];
  };
```

3. Start a job on the runner, for example with this `.gitlab-ci.yml`:

```yml
build-job:
  stage: build
  tags:
    - your-runner-tag
  script:
    - echo "Hello world"
```

### Expected behaviour

The job passes with "Hello world". Actual behaviour is job failing with `bash: line 164: git: command not found`.

### Screenshots

_No response_

### Relevant log output

Job log:

```console
Running with gitlab-runner 17.11.0 (v17.11.0)
  on test_machine_xxxxxxxxxxxx xxxxxxxxx, system ID: xxxxxxxxxxxxxx
Preparing the "shell" executor 00:00
Using Shell (bash) executor...
Preparing environment
Running on machine...
Getting source from Git repository 00:00
Fetching changes with git depth set to 20...
bash: line 164: git: command not found
Cleaning up project directory and file based variables
ERROR: Job failed: exit status 1
```

Systemd service log:

```console
Checking for jobs... received                       job=4593 repo_url=https://gitlab.xxx.com/xxx/test.git runner=xxxxxxxxx
Added job to processing list                        builds=1 job=4593 max_builds=1 project=135 repo_url=https://gitlab.xxx.com/xxx/test.git time_in_queue_seconds=3
Job succeeded                                       duration_s=-1e-09 job=4593 project=135 runner=xxxxxxxxx
Appending trace to coordinator...ok                 code=202 job=4593 job-log=0-1303 job-status=running runner=xxxxxxxxx sent-log=0-1302 status=202 Accepted update-interval=1m0s
Updating job...                                     bytesize=1303 checksum=crc32:04352a04 job=4593 runner=xxxxxxxxx
Submitting job to coordinator...ok                  bytesize=1303 checksum=crc32:04352a04 code=200 job=4593 job-status=success runner=xxxxxxxxx update-interval=0s
Removed job from processing list                    builds=0 job=4593 max_builds=1 project=135 repo_url=https://gitlab.xxx.com/xxx/test.git time_in_queue_seconds=3
```

### Additional context

A workaround for it is to install packages that are only meant for the runner system-wide:
```nix
{
  environment.systemPackages = config.services.gitlab-runner.extraPackages;
}
```

Slightly related to https://github.com/NixOS/nixpkgs/issues/53985

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4jrqnz953az96zbap430zqd0dlrm5z0b-lix-2.93.0/share`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

### Notify maintainers

@NixOS/gitlab 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420039
