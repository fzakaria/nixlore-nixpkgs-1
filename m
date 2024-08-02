From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Fri, 02 Aug 2024 10:05:35 +0000
Message-ID: <328890.c2265028930@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2265028930
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robryk Thanks for taking a look and the quick response!

I did indeed try to simply use the wrapper, without any success. That said, I'm using Linux only occasionally and am not too familiar with the capability framework, so it is very well possible that I simply did overlook something.

Specifically, I tried the following wrapper for espanso under wayland:

```
({ config, lib, ... }: {
  security.wrappers.espanso = {
    source = "${lib.getExe pkgs.espanso-wayland}";
    capabilities = "cap_dac_override+eip";
    owner = "root";
    group = "root";
  }
})
```
If I start espanso with this via `/run/wrappers/bin/espanso service start --unmanaged`, it fails and the log (`/run/wrappers/bin/espanso log`) indicates that the process is missing the CAP_DAC_OVERRIDE capability. Above I used `cap_dac_override+eip` to be on the safe side. Espanso originally only requires `cap_dac_override+p` (see "Adding the required Capabilities" in the [documentation](https://espanso.org/docs/install/linux/#wayland-compile)).

Before I did this implementation, I had a quick look at the capability inheritance rules in the [man page](https://man7.org/linux/man-pages/man7/capabilities.7.html) and also at how these are transformed during a fork (under "Transformation of capabilities during execve()" in the man page). I admit that I might very well be misunderstanding something, but here is what I **think** might be the problem:

* The wrapper has the correct file capabilities set via the `security.wrappers` framework.
* If I understand the `security.wrappers` implementation correctly, [it raises those file capabilities on the wrapper into the ambient set](https://github.com/NixOS/nixpkgs/blob/b663d72f08ead954af19c42e18152186451a1666/nixos/modules/security/wrappers/wrapper.c#L205-L210), so that those capabilities are inherited when the wrapper forks the actual binary.
* Now, as explained in the [espanso documentation](https://espanso.org/docs/install/linux/#wayland-compile) (under "Security Considerations"), espanso is rather careful to drop any unnecessary capabilities whenever they are not required. In particular, the espanso main process (as started by the user) does not require those capabilities and [drops them before forking other processes](https://github.com/espanso/espanso/blob/335f6673d5a094d3a41972eb0d21f5a29f9d10dd/espanso/src/main.rs#L552-L557) (some of which **do** require the capabilities).
* Since espanso [drops the capabilities even from the permitted set](https://github.com/espanso/espanso/blob/335f6673d5a094d3a41972eb0d21f5a29f9d10dd/espanso/src/capabilities/linux.rs#L38-L42), this also clears the capabilities from the ambient set (see "Thread capability sets" in the [capabilities man page](https://man7.org/linux/man-pages/man7/capabilities.7.html)).
* The subsequent fork of the worker process uses `/proc/self/exe` to determine the forked binary. That link points not to the wrapper (with the file capabilities) but to the actual binary (without the file capabilities).
* So when the forking happens, the running process has no ambient capabilities set **and** does not use a binary with file capabilities. Thus, the worker process does not inherit the required capabilities.

Again, take this with a grain of salt, since I neither have much experience with the linux capabilities nor with Rust (so, I might be misreading what espanso is doing).
