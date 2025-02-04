From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Tue, 04 Feb 2025 04:19:24 +0000
Message-ID: <359365.c2632781943@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2632781943
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro Thanks for reporting, I created a x86 Azure VM and can reproduce the first issue. Interestingly, this is working well with arm64 VM because the arm64 variant binary (`/var/lib/waagent/Microsoft.CPlat.Core.RunCommandLinux-1.0.5/bin/run-command-extension-arm64`) is not a dynamic executable. A quick workaround is to enable `nix-ld`:

```nix
programs.nix-ld.enable = true;
```

I will look into it further in coming weeks (possibly try with `buildFHSEnv` to allow extensions binary to run in an FHS sandbox).

For the second issue, the cloud-init `set-passwords` cannot succeed because `/etc/ssh/sshd_config` is read-only by design since it is managed by Nix. I'll try to see if there are elegant ways to disable this module in future PRs.
