From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch{,-ui,ebpf}: is very broken
Date: Tue, 24 Jun 2025 15:56:21 +0000
Message-ID: <419093.c3001053711@nixpkgs.nixlore.dev>
In-Reply-To: <419093@nixpkgs.nixlore.dev>
References: <419093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419093#issuecomment-3001053711
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update wrt opensnitch: It now picks up audit backend, but unexpectedly lets even blocked traffic pass. Likely connected to the errors it logs:
```
vm-test-run-opensnitch> client_blocked_audit # [  188.611871] opensnitchd[620]: [2025-06-24 15:51:50]  ERR  Error adding audit rule, err32=exit status 255, err=exit status 255
vm-test-run-opensnitch> client_blocked_audit # [  188.685907] audisp-af_unix[594]: Client connected
vm-test-run-opensnitch> client_blocked_audit # [  188.703640] opensnitchd[620]: [2025-06-24 15:51:51]  INF  Process monitor method audit
vm-test-run-opensnitch> client_blocked_audit # [  188.715022] opensnitchd[620]: [2025-06-24 15:51:51]  ERR  Reconf() -> Init() error: &{2 <nil>}
vm-test-run-opensnitch> client_blocked_audit # [  188.734011] opensnitchd[620]: [2025-06-24 15:51:51]  ERR  [client] error loading config file: reloading configuration: %!s(<nil>)
```
Not sure what the 255 exit code actually means, and i didn't look into the other two at all. Maybe permission issues?
