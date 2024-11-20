From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama does not use custom directory
Date: Wed, 20 Nov 2024 17:20:01 +0000
Message-ID: <357604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357604
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Given a home the service does not have the permissions to create files

## Steps To Reproduce

Steps to reproduce the behavior:
```
reloading the following units: firewall.service
warning: the following units failed: ollama.service
× ollama.service - Server for local large language models
     Loaded: loaded (/etc/systemd/system/ollama.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2024-11-20 12:17:40 EST; 1s ago
   Duration: 1min 21.931s
 Invocation: 1cc42576b5d146808b1ec8945474556b
    Process: 28042 ExecStart=/nix/store/g8l9kbff2sk2fr6xkhhvdg953n64mdw8-ollama-0.3.12/bin/ollama serve (code=exited, status=200/CHDIR)
   Main PID: 28042 (code=exited, status=200/CHDIR)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 1.9M
        CPU: 39ms

Nov 20 12:17:40 Mythra systemd[1]: Starting Server for local large language models...
Nov 20 12:17:40 Mythra (ollama)[28042]: ollama.service: Changing to the requested working directory failed: Permission denied
Nov 20 12:17:40 Mythra (ollama)[28042]: ollama.service: Failed at step CHDIR spawning /nix/store/g8l9kbff2sk2fr6xkhhvdg953n64mdw8-ollama-0.3.12/bin/ollama: Permission denied
Nov 20 12:17:40 Mythra systemd[1]: ollama.service: Main process exited, code=exited, status=200/CHDIR
Nov 20 12:17:40 Mythra systemd[1]: ollama.service: Failed with result 'exit-code'.
Nov 20 12:17:40 Mythra systemd[1]: Failed to start Server for local large language models.
warning: error(s) occurred while switching to the new configuration

nixos-config on  main [!] took 29s 
```
```
{ config, ... }:
{
  services.ollama = {
    enable = true;
    openFirewall = true;
    user = "ollama";
    group = "ollama";
    home = "/home/ollama";
    models = "${config.services.ollama.home}/models";
    loadModels = [
      "openchat"
      "codellama"
    ];
  };
}
```
```
nixos-config on  main [!] 
❯ ls -lah /home/
total 36K
drwxr-xr-x  6 root    root   4.0K Nov 20 11:56 .
drwxr-xr-x 20 root    root   4.0K Nov 19 16:54 ..
drwx------  2 root    root    16K May 16  2024 lost+found
drwxrwxrwx  2 ollama  ollama 4.0K Nov 20 11:56 ollama
drwx------ 50 redhawk users  4.0K Nov 20 12:17 redhawk
```
## Expected behavior

I've given 777 permissions and made sure the groups are correct.

## Screenshots

## Additional context

## Metadata

## Notify maintainers
@abysssol @dit7ya @elohmeier

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357604
