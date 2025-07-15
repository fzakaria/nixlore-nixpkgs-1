From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Tue, 15 Jul 2025 13:52:13 +0000
Message-ID: <423642.c3073690348@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#issuecomment-3073690348
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NIxOS/systemd

Some thoughts:

Yes, I retract what I said about not enabling `run0` by default. The privilege escalation is fundamentally in `nixos/modules/security/polkit.nix`, in the default `security.polkit.adminIdentities`. `pkexec` works on every system with setuid wrappers and polkit enabled. `systemd-run` doesn’t even require the setuid wrappers. Therefore, the security‐relevant decision is made by `security.polkit.enable`, which is already not the default; perhaps we might change that in future if we want to encourage use of `run0` over `sudo`, but that is out of scope here.

(Edit: To be clear, that means that even if we wire up the PAM service, `run0` will not work by default, and there is no possible security risk. Many modules, mostly for desktop environments, do turn on `security.polkit.enable`. But the security‐relevant decision is being made there, not in wiring up `run0` to work in the presence of polkit. It is polkit that provides the mechanism for privilege escalation.)

So there is no point to treating `run0` specially, and we should not diverge from systemd upstream by overriding or omitting binaries. The module as it stands would also break systems that deliberately disable setuid wrappers, for which `run0` is especially compelling. The PAM configuration is harmless by itself in the absence of polkit. Therefore, we should not have `security.run0.enable`, and I don’t personally see any point to a `security.run0` module that would contain only `pamCfg`, as the PAM configuration can be adjusted by the user directly.

We should instead unconditionally set `security.pam.services.systemd-run0` up, likely in one of the existing NixOS systemd modules. I am not sure exactly what configuration we should set. I have the same snippet as in https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2193892036 copied in my configuration, but I can’t tell if we want those settings, or how the result compares to the [suggested upstream PAM configuration](https://github.com/systemd/systemd/blob/987d283aca47383933d47d448f407f2f42b62c77/src/run/systemd-run0.in). Hopefully someone else knows more than me about the PAM details here.
