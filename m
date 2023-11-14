From: "sgonzalezoyuela" <sgonzalezoyuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos gocd-agent module uses wrong bootstrap jar path in startup script
Date: Tue, 14 Nov 2023 22:40:03 +0000
Message-ID: <267544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267544
X-GitHub-Login: sgonzalezoyuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When defining a gocd-agent service in Nixos, the service fails to start because the -jar option passed to the java command refers to `{store-path}/go-agent/agent-bootstrapper.jar` .  The file is actually found in the lib folder inside /go-agent 

### Steps To Reproduce
1. Define a gocd-agent service in  your Nixos configuration.
2. Rebuild switch
3. The service fails to start

`Error: Unable to access jarfile /nix/store/ddlhmlsn4l2h8gcajsfcfq0mrslgi480-gocd-agent-23.1.0/go-agent/agent-bootstrapper.jar`

### Expected behavior
The service should start correctly

### Screenshots
```console
nov 14 19:15:54 emcb gocd-agent-start[1792]: Error: Unable to access jarfile /nix/store/ddlhmlsn4l2h8gcajsfcfq0mrslgi480-gocd-agent-23.1.0/go-agent/agent-bootstrapper.jar
nov 14 19:15:54 emcb systemd[1]: gocd-agent.service: Main process exited, code=exited, status=1/FAILURE
nov 14 19:15:54 emcb systemd[1]: gocd-agent.service: Failed with result 'exit-code'.
```

### Additional context
Server service scripts includes lib folder and starts without issues.

### Notify maintainers


### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.05 (Stoat), 23.05.20231105.aeefe20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267544
