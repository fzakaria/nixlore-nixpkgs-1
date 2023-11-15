From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Wed, 15 Nov 2023 22:59:27 +0000
Message-ID: <267693.c1813400472@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1813400472
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume that you mean the configuration file as defined above: `finalConfig = ''"$RUNTIME_DIRECTORY"/wpa_supplicant.conf'';`
>
> That in combination with `serviceConfig.RuntimeDirectoryMode = "700";` would let me believe, that it should already be only readable by root. So the file is currently world-readable?

Ah, misread my `ls` output: it's only readable for `wheel`; that's *a lot* less concerning, though not ideal:
for instance, should I start an untrusted process on my machine, it could still read the configuration even if it was otherwise sandboxed and unable to elevate privileges (via `PRCTL_NO_NEW_PRIVS`), couldn't interact with my homedir, etc.

> If that is the case then also, since we know exactly which file to address, should we use `chmod` on that file, rather than using `umask` and then reverting back the `umask`?

I expect using umask is likely more robust w.r.t. future changes in the config-generation script, since it affects all files (temporary or not) generated during its execution
