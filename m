From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpu-screen-recorder: fails to record
Date: Fri, 18 Oct 2024 22:37:00 +0000
Message-ID: <349648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349648
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

gpu-screen-recorder after latest bump/module change does not record.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable gpu-screen-recorder module. `programs.gpu-screen-recorder.enable = true;`
2. Run a command like: `gpu-screen-recorder -w DP-1 -c mkv -q ultra -f 60 -k av1 -o ~/Videos`
3. See error that program is not in PATH.
4. Add `gpu-screen-recorder` to `environment.systemPackages`, rebuild
5. Run command again and see:
```
┌───────────────────>
│keenan in ~
❌255 ❄️ zsh ›
└─>gpu-screen-recorder -w DP-1 -c mkv -q ultra -f 60 -k av1 -o /home/keenan/Videos
amdgpu: amdgpu_cs_ctx_create2 failed. (-13)
gsr error: gsr_kms_client_init: gsr-kms-server is not installed (/nix/store/pw1kisi5r82ck96f46lqggbxlvklarmm-gpu-screen-recorder-4.2.1/bin/.wrapped/gsr-kms-server not found)
gsr error: gsr_capture_start failed
```
### Expected behavior
A clear and concise description of what you expected to happen.

Should start recording.

### Screenshots
If applicable, add screenshots to help explain your problem.

![image](https://github.com/user-attachments/assets/582b4b87-9167-480e-ac22-569f86edc384)

### Additional context
Add any other context about the problem here.

I didn't see this behavior in testing the changes, so I must've done something wrong.

### Notify maintainers
@DontEatOreo
@dec05eba (tagging for GSR knowledge)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.3, NixOS, 24.11 (Vicuna), 24.11.20241016.5785b6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/w7nfn4lcfisddz14b0y8n05rjf0dl5lq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349648
